From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: Fix missing lib.mdDoc
Date: Thu, 28 Sep 2023 21:07:21 +0000
Message-ID: <257887.rc1340669826@nixpkgs.nixlore.dev>
In-Reply-To: <257887.rc1340653343@nixpkgs.nixlore.dev>
References: <257887@nixpkgs.nixlore.dev> <257887.rc1340653343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257887#discussion_r1340669826
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -44,7 +44,7 @@ in
>          };
>        };
>        default = { };
> -      description = ''
> +      description = lib.mdDoc ''

For release-23.05 it is. Do you want me to just target release-23.05 instead?
