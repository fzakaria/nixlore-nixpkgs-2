From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsukae: init at unstable-2021-04-19
Date: Sat, 08 May 2021 19:36:06 +0000
Message-ID: <122020.rc628788093@nixpkgs.nixlore.dev>
In-Reply-To: <122020.patch.62d2d1953e6b@nixpkgs.nixlore.dev>
References: <122020@nixpkgs.nixlore.dev> <122020.patch.62d2d1953e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122020#discussion_r628788093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tsukae/default.nix b/pkgs/applications/misc/tsukae/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Show off your most used shell commands.";
> +    homepage = "https://github.com/irevenko/tsukae";
> +    license = licenses.mit;
> +    mainProgram = pname;
> +    maintainers = with maintainers; [ l3af ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

buildGoModule defaults to this.
