From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sat, 15 Oct 2022 18:25:23 +0000
Message-ID: <191665.c1279801506@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#issuecomment-1279801506
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test installer.simple
@ofborg test simple
@ofborg test non-default-filesystems
@ofborg test swap-partition
@ofborg test systemd-boot.basic
@ofborg test systemd-boot.update
@ofborg test systemd-boot.switch-test
@ofborg test secureboot.basic
