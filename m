From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 18:04:50 +0000
Message-ID: <257525.rc1398248680@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398248680
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +## Create a secret {#module-boot-clevis-create-secret}
> +
> +Secrets have to be created through the clevis command line. 3 types of policies are supported:
> +
> +1) TPM policies
> +
> +Secrets are binded against the presence of a TPM2 device, for example:

Typo/improper conjugation: binded => bound. 

And is this the correct word? The `clevis` verb is `encrypt` and it talks about a "pin". 

> First, is the pin. In clevis terminology, a pin is a plugin which implements automated decryption. We simply pass the name of a pin here.

I note that this terminology doesn't use that word. Should it? The word "pinned" makes quite a bit of sense to me, and likely should replace all uses of "bound" / "binded" throughout.
