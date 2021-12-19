From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: run fsck on battery too
Date: Sun, 19 Dec 2021 08:12:52 +0000
Message-ID: <151156.c997348004@nixpkgs.nixlore.dev>
In-Reply-To: <151156@nixpkgs.nixlore.dev>
References: <151156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151156#issuecomment-997348004
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weren't the long fsck's mainly a ext2 or ext3 problem instead of ext4?

think so. didn't intend to reference fsck speed either, just that skipping fsck on boot is a thing that would've mostly benefited extN (and others that do periodic fscks when nothing looks wrong). if they don't do it anymore we needn't keep that optimization around either.
