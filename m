From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 09 Nov 2023 13:38:25 +0000
Message-ID: <252790.rc1388013706@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1365370888@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1365370888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1388013706
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +        };
> +      }
> +      (lib.mkIf (cfg.vpcs.enable) {
> +        VPCS.vpcs_path = lib.mkIf (cfg.vpcs.enable) "${cfg.vpcs.package}/bin/vpcs";
> +      })
> +      (lib.mkIf (cfg.dynamips.enable) {
> +        Dynamips.dynamips_path = lib.mkIf (cfg.dynamips.enable) "${cfg.dynamips.package}/bin/dynamips";
> +      })

Fixed
