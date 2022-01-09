From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 02:33:36 +0000
Message-ID: <153038.rc780727319@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780727319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -67,9 +87,14 @@ in {
> [...]
>        };
>      };
>  
>      environment.systemPackages = [ pkgs.thelounge ];
>    };
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ winter ];

Thanks!
