From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 17:47:34 +0000
Message-ID: <198470.rc1014868094@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014867852@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014867852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014868094
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -80,6 +85,35 @@ in {
> [...]
> +        This option uses OpenSSL PHP extension linked against OpenSSL 1.x rather
> +        than latest OpenSSL (≥ 3), this is not recommended except if you need
> +        it.
> +
> +        Server-side encryption in NextCloud uses RC4 ciphers, a broken cipher
> +        since ~2004.
> +
> +        This cipher has been disabled in OpenSSL ≥ 3 and require

done
