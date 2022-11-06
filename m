From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 17:50:34 +0000
Message-ID: <198470.rc1014868430@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014868430
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -640,6 +674,16 @@ in {
> [...]
> +          You enabled OpenSSL 1.x for NextCloud, this is not necessary except if you
> +          are running a RC4-based server side encryption, we advise you to disable server-side
> +          encryption and disable this option to run using OpenSSL 3.x.
> +
> +          See <https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/encryption_configuration.html#disabling-encryption>
> +          on how to disable server-side encryption.
> +
> +          If you think this warning is unwarranted, please open an issue in nixpkgs.

IMHO the last sentence can be left out.
