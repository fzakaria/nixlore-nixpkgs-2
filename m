From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] zfs: 2.1.4 -> 2.1.5
Date: Sun, 03 Jul 2022 19:59:29 +0000
Message-ID: <178830.c1173162122@nixpkgs.nixlore.dev>
In-Reply-To: <178830@nixpkgs.nixlore.dev>
References: <178830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178830#issuecomment-1173162122
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura @flokli  any ideas why this breaking change [1] was not caught by Hydra? How can we prevent such problems to happen in the future?

[1]:  If `boot.kernelPackages` is set to `config.boot.zfs.package.latestCompatibleLinuxPackages`, the build fails with the error reported in #179551
