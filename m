From: "ThorbenJ" <ThorbenJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMware guest additions support for aarch64
Date: Mon, 03 Jul 2023 09:55:24 +0000
Message-ID: <147650.c1617760575@nixpkgs.nixlore.dev>
In-Reply-To: <147650@nixpkgs.nixlore.dev>
References: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650#issuecomment-1617760575
X-GitHub-Login: ThorbenJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to have vmware guest on aarch64 too. I'm running VMWare Fusion on my M1 macbook.

I tried the above, of disabling the vmware-guest.nix and adding my own with the assert modified to accept Aarch64. However it not building x11 mouse is one issue, but even with headless = true it still fails; in this case vmw_vpscsi fails in the kernel build:

![image](https://github.com/NixOS/nixpkgs/assets/1284751/3d4952a0-7c61-45bd-8b29-26bb8cc72d47)
