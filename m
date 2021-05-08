From: "L3afMe" <L3afMe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsukae: init at unstable-2021-04-19
Date: Sat, 08 May 2021 22:32:21 +0000
Message-ID: <122020.rc628804224@nixpkgs.nixlore.dev>
In-Reply-To: <122020.rc628788105@nixpkgs.nixlore.dev>
References: <122020@nixpkgs.nixlore.dev> <122020.rc628788105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122020#discussion_r628804224
X-GitHub-Login: L3afMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tsukae/default.nix b/pkgs/applications/misc/tsukae/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  runVend = true;
> +
> +  meta = with lib; {
> +    description = "Show off your most used shell commands.";
> +    homepage = "https://github.com/irevenko/tsukae";
> +    license = licenses.mit;
> +    mainProgram = pname;

I was informed that there is currently a bug with packages versioned `unstable-YYYY-MM-DD`, which requires mainProgram to be specified. If that is false then I can remove it.
