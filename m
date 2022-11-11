From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Fri, 11 Nov 2022 00:28:31 +0000
Message-ID: <198470.rc1019727930@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1019727930
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -649,6 +688,23 @@ in {
> [...]
> +          If you don't use that feature, you can switch to OpenSSL 3 and get
> +          rid of this warning by declaring
> +
> +            services.nextcloud.enableBrokenCiphersForSSE = false;
> +
> +          If you need to use server-side encryption you can ignore this waring.
> +          Otherwise you'd have to disable server-side encryption first in order
> +          to be able to safely disable this option and get rid of that warning.

`this` or `that` warning?
