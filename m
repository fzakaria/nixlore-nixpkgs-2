From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sat, 15 Oct 2022 21:03:00 +0000
Message-ID: <191665.c1279831612@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#issuecomment-1279831612
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danielfullmer I don't know if you have noticed this, but it seems like latest systemd-boot has changed his version format, I thought it was related to my PR, but it was more due to a systemd-boot bump, see https://github.com/NixOS/nixpkgs/pull/191665/commits/61e53905bc19fc11b07c86bed115b3a7fe882f7e — I suppose it would be nice to backport this to master, but I was not able to `nix-build systemd-boot.nix -A update` on master, @roberth do you have an idea if there were changes in how NixOS tests are supposed to be run?
