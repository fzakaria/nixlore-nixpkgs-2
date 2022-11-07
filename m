From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 07 Nov 2022 13:37:54 +0000
Message-ID: <198470.rc1015432728@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1015224266@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1015224266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1015432728
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -80,6 +85,35 @@ in {
> [...]
> +        a specific legacy profile to re-enable it.
> +
> +        If you upgrade to a NextCloud using OpenSSL ≥ 3 and have
> +        server-side encryption configured, you will not be able to access
> +        your files anymore, enabling this option can restore access to your files.
> +
> +        It is advised to [disable server-side encryption](https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/encryption_configuration.html#disabling-encryption) as it is unclear
> +        it provides any amount of security beyond encryption for S3-style buckets

Done.
