From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Wed, 21 Apr 2021 04:02:15 +0000
Message-ID: <120010.rc617184372@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc617129526@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc617129526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r617184372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,299 @@
> [...]
> +              It can be helpful to help systemd or any other service system to keep track
> +              of the main process across upgrades. PID file is not created unless this option
> +              is set or if SOZU_PID_FILE_PATH environment variable was defined at build time.
> +            '';
> +          };
> +
> +          tls_provider = mkOption {
> +            type = types.str;

something like 
https://github.com/nix-community/home-manager/blob/db00b39a9abec04245486a01b236b8d9734c9ad0/modules/accounts/email.nix#L191
