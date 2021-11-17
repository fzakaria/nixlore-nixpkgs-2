From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram: modprobe: ERROR: could not insert 'zram': Invalid argument
Date: Wed, 17 Nov 2021 16:11:25 +0000
Message-ID: <146383.c971730285@nixpkgs.nixlore.dev>
In-Reply-To: <146383@nixpkgs.nixlore.dev>
References: <146383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146383#issuecomment-971730285
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

find doesn't work with symlinks

fd with -L does 
```
fd -L "zram" /run/booted-system/kernel-modules
/run/booted-system/kernel-modules/lib/modules/5.14.14-xanmod2-cacule/kernel/drivers/block/zram
/run/booted-system/kernel-modules/lib/modules/5.14.14-xanmod2-cacule/kernel/drivers/block/zram/zram.ko.xz
```
