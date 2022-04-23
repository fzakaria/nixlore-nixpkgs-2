From: "wernerb" <wernerb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sat, 23 Apr 2022 13:33:11 +0000
Message-ID: <169693.c1107472820@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107472820
X-GitHub-Login: wernerb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scratch my previous comment. There is nothing wrong with `systemd-bootaa64.efi`. The file I have now in `/boot/EFI/systemd` is the exact same as the efi it wants to install. It must be in `bootctl` perhaps the versioning was added on ?
