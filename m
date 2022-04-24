From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sun, 24 Apr 2022 20:52:07 +0000
Message-ID: <169693.c1107916198@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107916198
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! At least something is working \o/ I think that in order to get past `Skipping "/boot/EFI/BOOT/BOOTAA64.EFI", since it's owned by another boot loader.` you could use `nixos-rebuild switch --install-bootloader`.
