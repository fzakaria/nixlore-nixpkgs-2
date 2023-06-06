From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Tue, 06 Jun 2023 02:29:18 +0000
Message-ID: <227947.c1577800197@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1577800197
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! I'm doing fun things with uboot 2023.07-rc3 right now and I hit the relative path vs absolute path bug. Is there a reason it can't be hardcoded to `/boot/nixos`? if extlinux.conf is always in `/boot/extlinux` and the path is always `../nixos` then it would seem like that implies it's always in the same location 

For reference I'm booting on SoQuartz Blade & PineTab2
