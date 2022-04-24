From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable EFI stripping
Date: Sun, 24 Apr 2022 17:00:40 +0000
Message-ID: <169985.c1107878947@nixpkgs.nixlore.dev>
In-Reply-To: <169985@nixpkgs.nixlore.dev>
References: <169985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169985#issuecomment-1107878947
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that this fixes upgrading systemd-boot on aarch64-linux:

```
aether.delroth.net | copying 0 paths...
aether.delroth.net | Copied "/nix/store/w0n6sz2b3jb123nhjqr46610ikskpxxn-systemd-250.4/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/systemd/systemd-bootaa64.efi".
aether.delroth.net | Copied "/nix/store/w0n6sz2b3jb123nhjqr46610ikskpxxn-systemd-250.4/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/BOOT/BOOTAA64.EFI".
aether.delroth.net | updating systemd-boot from (249.7) to (250.4)
```
