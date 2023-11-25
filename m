From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 25 Nov 2023 17:02:16 +0000
Message-ID: <257525.rc1405173289@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1399295735@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1399295735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1405173289
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,51 @@
> [...]
> +[Clevis](https://github.com/latchset/clevis)
> +is a framework for automated decryption of resources.
> +Clevis allows for secure unattended disk decryption during boot, using decryption policies that must be satisfied for the data to decrypt.
> +
> +
> +## Create a secret {#module-boot-clevis-create-secret}
> +
> +Secrets have to be created through the clevis command line. 3 types of policies are supported:

The secret is never plaintext, just to be clear on that. Nevertheless, it's still better if it doesn't end up in the store
