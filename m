From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Wed, 29 Nov 2023 17:34:57 +0000
Message-ID: <257525.rc1409648818@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1409648818
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,52 @@
> [...]
> +[Clevis](https://github.com/latchset/clevis)
> +is a framework for automated decryption of resources.
> +Clevis allows for secure unattended disk decryption during boot, using decryption policies that must be satisfied for the data to decrypt.
> +
> +
> +## Create a JWE file containing your secret {#module-boot-clevis-create-secret}
> +
> +The first step is to embbed your secret in a [JWE](https://en.wikipedia.org/wiki/JSON_Web_Encryption) file.

Typo: embbed => embed
