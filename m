From: "hannseman" <hannseman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 18:47:08 +0000
Message-ID: <257525.rc1391532206@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391532206
X-GitHub-Login: hannseman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
> @@ -0,0 +1,107 @@
> [...]
> +          description = lib.mdDoc "Clevis JWE secret file used to decrypt the device at boot";
> +          type = types.path;
> +        };
> +      }));
> +    };
> +
> +    boot.initrd.clevis.useTang = mkOption {
> +      description = "Wether the clevis secret used to decrypt the devices are binded to a Tang server";

```suggestion
      description = "Whether the clevis secret used to decrypt the devices is bound to a Tang server";
```
