From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 24 Oct 2023 09:38:14 +0000
Message-ID: <231951.rc1369885723@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1232449138@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1232449138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1369885723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -271,6 +331,23 @@ in {
>          }
>        ]) (builtins.attrNames cfg.extraFiles);
>  
> +    warnings = lib.optional cfg.secureBoot.enable
> +    ''You enabled Lanzaboote's experimental SecureBoot implementation.

This is important otherwise there might be extra spaces in front of the warning which shouldn't be there
