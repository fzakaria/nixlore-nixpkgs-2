From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions to 1.0.0
Date: Mon, 17 Aug 2020 08:55:53 +0000
Message-ID: <95655.rc471337607@nixpkgs.nixlore.dev>
In-Reply-To: <95655.rc471274996@nixpkgs.nixlore.dev>
References: <95655@nixpkgs.nixlore.dev> <95655.rc471274996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95655#discussion_r471337607
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -62,15 +62,15 @@ let
> [...]
> +        experimental  = bdist { sha256 = "0r0lplns8nxna2viv8qyx9mp4cckdvx6k20w2g2fwnj3jjmf3nc1"; version = "1.0.0"; };
>        };
>        demo = {
> -        stable        = bdist { sha256 = "07qknasaqvzl9vy1fglm7xmdi7ynhmslrb0a209fhbfs0s7qqlgi"; version = "0.17.79"; };
> +        stable        = bdist { sha256 = "0h9cqbp143w47zcl4qg4skns4cngq0k40s5jwbk0wi5asjz8whqn"; version = "1.0.0"; };
>        };
>      };
>      i686-linux = let bdist = bdistForArch { inUrl = "linux32"; inTar = "i386"; }; in {

You are right, the commit comment suggests that all versions are updated to 1.0.0 but 0.14.23 is the latest 32bit version, see https://factorio.com/download/archive.

I will adjust the commit message.
