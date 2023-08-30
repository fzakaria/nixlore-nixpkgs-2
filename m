From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 09:55:55 +0000
Message-ID: <252283.rc1310013528@nixpkgs.nixlore.dev>
In-Reply-To: <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310013528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -510,6 +537,16 @@ in {
>          ];
>        }
>  
> +      # if cfg.enableBundledFccUnlockScripts is set, populate
> +      # networking.networkmanager.fccUnlockScripts with the values from
> +      # pkgs.modemmanager.passthru.fccUnlockScripts.

We don't have networking.networkmanager.package?
