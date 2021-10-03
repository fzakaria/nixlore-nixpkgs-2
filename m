From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcat: init at unstable-2021-09-06
Date: Sun, 03 Oct 2021 18:34:58 +0000
Message-ID: <140202.rc720868773@nixpkgs.nixlore.dev>
In-Reply-To: <140202.rc720738043@nixpkgs.nixlore.dev>
References: <140202@nixpkgs.nixlore.dev> <140202.rc720738043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140202#discussion_r720868773
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/webcat/default.nix b/pkgs/tools/misc/webcat/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1apnra58mqrazbq53f0qlqnyyhjdvvdz995yridxva0fxmwpwcjy";
> +
> +  meta = with lib; {
> +    homepage = "https://rumpelsepp.org/blog/ssh-through-websocket/";
> +    description = "The lightweight swiss army knife for websockets";
> +    license = licenses.gpl3Plus;

Yeah I'm not sure, I didn't see any text at the top of any of the source files. I'm not sure what we should default to if its not specified.
