From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 18:06:27 +0000
Message-ID: <257525.rc1398248819@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398248819
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,49 @@
> [...]
> +```
> +
> +For more commplete documentation on how to generate a secret with clevis, see the [clevis documentation](https://github.com/latchset/clevis).
> +
> +
> +## Activate unattended decryption of a ressource at boot {#module-boot-clevis-activate}
> +
> +In order to activate unattended decryption of a ressource at boot, enable the `clevis` module:

Typo: ressource => resource
