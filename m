From: "josqu4red" <josqu4red@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Librecomputer CC custom build
Date: Sun, 13 Nov 2022 11:36:49 +0000
Message-ID: <200863.c1312708728@nixpkgs.nixlore.dev>
In-Reply-To: <200863@nixpkgs.nixlore.dev>
References: <200863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200863#issuecomment-1312708728
X-GitHub-Login: josqu4red
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @samueldr, thanks for the quick and detailed feedback!

In addition to this being my first contribution to nixpkgs, the subject is way out of my area of expertise. I just happen to own a "LePotato" and would like it to run Nixos :) It's currently running a vendor-packaged Armbian, so I never had to worry about bootloaders...
I did not know about Tow-boot, but solving "how do I boot $THING on my $ARM_SBC" seems like a valuable goal :)

> I'm not sure what you're describing here.

This is what I somewhat understood from the U-Boot doc, but it may be unaccurate indeed.

Not sure how to move forward with this change:
1. In its current form, I'm not so happy about how the extra repo is handled (copying files and "rewriting" Makefile in postBuild).
2. As you point out, it seems it would work with linux-meson, but I need to dig more for how to use it.
3. I would not mind doing with tow-boot though it's another new thing for me :)
What do you think ?
