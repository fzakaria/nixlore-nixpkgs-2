From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: add settings option to supersede configFile
Date: Sat, 13 Jun 2020 22:00:27 +0000
Message-ID: <89781.rc439772516@nixpkgs.nixlore.dev>
In-Reply-To: <89781.patch.f1a4b100fd19@nixpkgs.nixlore.dev>
References: <89781@nixpkgs.nixlore.dev> <89781.patch.f1a4b100fd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89781#discussion_r439772516
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -4,18 +4,51 @@ with lib;
> [...]
> +          debug = {
> +            address = "localhost:9430";
> +            prometheus = true;
> +          };
> +        }
> +      '';
> +      description = ''
> +        Configuration for CoreRAD, see <link xlink:href="https://github.com/mdlayher/corerad/blob/master/internal/config/default.toml"/> for supported values. Ignored if configFile is set.'';

Could use some newlines here
