From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.xf86videovmware is broken
Date: Wed, 24 Nov 2021 00:55:31 +0000
Message-ID: <147199.c977329001@nixpkgs.nixlore.dev>
In-Reply-To: <147199@nixpkgs.nixlore.dev>
References: <147199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147199#issuecomment-977329001
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we may have to update xorgserver
OUR https://github.com/archlinux/svntogit-packages/blob/2a7f97920df7552010297dd032ba241bb62e40bb/trunk/PKGBUILD#L115

there's a abi difference between the version were using now and the newest version

NEW https://github.com/archlinux/svntogit-packages/blob/3ec992a18d8a4d9fbfbae977ac951402018b649d/trunk/PKGBUILD#L102

xf86videovmware wants a newer abi than ours https://github.com/archlinux/svntogit-packages/commit/3adc4d4b05c6cc49b557a879f3793882ef21a5c2#diff-3e341d2d9c67be01819b25b25d5e53ea3cdf3a38d28846cda85a195eb9b7203a
