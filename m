From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 17 Feb 2023 19:12:46 +0000
Message-ID: <176828.rc1110237132@nixpkgs.nixlore.dev>
In-Reply-To: <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1110237132
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -649,6 +650,7 @@ in {
>    systemd-initrd-btrfs-raid = handleTest ./systemd-initrd-btrfs-raid.nix {};
>    systemd-initrd-luks-fido2 = handleTest ./systemd-initrd-luks-fido2.nix {};
>    systemd-initrd-luks-keyfile = handleTest ./systemd-initrd-luks-keyfile.nix {};
> +  systemd-initrd-luks-empty-passphrase = handleTest ./systemd-initrd-luks-empty-passphrase.nix {};

This file doesn't exist. I'm guessing it's supposed to be like this?

```suggestion
  systemd-initrd-luks-empty-passphrase = handleTest ./initrd-luks-empty-passphrase.nix { systemdStage1 = true; };
```
