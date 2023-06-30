From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: init at 1.7.2
Date: Fri, 30 Jun 2023 17:31:48 +0000
Message-ID: <240386.rc1248117333@nixpkgs.nixlore.dev>
In-Reply-To: <240386@nixpkgs.nixlore.dev>
References: <240386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240386#discussion_r1248117333
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/DoomRunner/default.nix b/pkgs/games/doom-ports/DoomRunner/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    categories = [ "Game" ];
> +    icon = "DoomRunner";
> +    type = "Application";
> +    exec = "DoomRunner";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "DoomRunner";

```suggestion
  pname = "doomrunner";
```
The pname must not contain uppercase letters.
https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
