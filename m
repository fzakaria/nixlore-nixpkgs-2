From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS enabled in nixos/modules/profiles/base.nix breaks linuxPackages_latest
Date: Thu, 01 Sep 2022 07:37:05 +0000
Message-ID: <189184.c1233871488@nixpkgs.nixlore.dev>
In-Reply-To: <189184@nixpkgs.nixlore.dev>
References: <189184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189184#issuecomment-1233871488
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;` on my machines with zfs without issues.
