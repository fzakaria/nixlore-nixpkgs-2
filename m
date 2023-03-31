From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Fri, 31 Mar 2023 07:09:07 +0000
Message-ID: <216886.c1491418515@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1491418515
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the problem was fixed in uboot 17 days ago... So we'd need a uboot update in nixos and a working hydra build 

https://github.com/u-boot/u-boot/commit/0e8c94054fd80535e868900deb978a9a1ebcab67
