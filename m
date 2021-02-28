From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_cosmopolitan_libc_for_"=CE=B1c=CF=84=C2=B5=CE=B1lly_p=CE=B4?= =?utf-8?q?r=CF=84=CE=B1bl=CE=B5_=CE=B5x=CE=B5c=C2=B5=CF=84=CE=B1bl=CE=B5"?= =?utf-8?q?s?=
Date: Sun, 28 Feb 2021 18:59:36 +0000
Message-ID: <113195.c787502935@nixpkgs.nixlore.dev>
In-Reply-To: <113195@nixpkgs.nixlore.dev>
References: <113195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113195#issuecomment-787502935
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MIght be good to have this as a variant of pkgsStatic.

There's a potential issue in that the αpε format bootstrap itself by editing the first kB of the executable, which we cant do in the store. We might have to write a different bootstrap mechanism, but we can still use the libc and all the cross-platform work. That's not to say we shouldn't offer stock cosmo alongside that, that's awesome too!
