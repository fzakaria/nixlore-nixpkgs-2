From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qtile: fixes
Date: Tue, 05 Apr 2022 19:10:02 +0000
Message-ID: <167381.rc843171711@nixpkgs.nixlore.dev>
In-Reply-To: <167381.rc843167923@nixpkgs.nixlore.dev>
References: <167381@nixpkgs.nixlore.dev> <167381.rc843167923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167381#discussion_r843171711
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -7,19 +7,34 @@ let
> [...]
> +    package = mkOption {
> +      type = package;
> +      default = pkgs.qtile;
> +      defaultText = "pkgs.qtile";
> +      description = ''
> +          The qtile package to be ran.
> +      '';
> +    };

didn't know this existed. Thanks
