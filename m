From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot entries broken, ignoring generation 'None'
Date: Sat, 26 Feb 2022 16:08:49 +0000
Message-ID: <159623.c1052253202@nixpkgs.nixlore.dev>
In-Reply-To: <159623@nixpkgs.nixlore.dev>
References: <159623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159623#issuecomment-1052253202
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, boot partition is full and this is the layout in it:
```
$ ls -1 /boot/loader/entries/
nixos-generation-122.conf
nixos-generation-123.conf
nixos-generation-124.conf
nixos-generation-125.conf
nixos-generation-126.conf
nixos-generation-127.conf
nixos-generation-128.conf
nixos-generation-129.conf
nixos-generation-130.conf
nixos-generation-131.conf
nixos-generation-132.conf
nixos-generation-136.conf.tmp
nixos-generation-139.conf.tmp
nixos-generation-140.conf.tmp
nixos-generation-141.conf.tmp
nixos-generation-142.conf.tmp
```
