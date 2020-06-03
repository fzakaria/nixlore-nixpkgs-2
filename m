From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newtonwars: symlink nw to newtonwars
Date: Wed, 03 Jun 2020 22:10:08 +0000
Message-ID: <89446.r423972748@nixpkgs.nixlore.dev>
In-Reply-To: <89446@nixpkgs.nixlore.dev>
References: <89446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89446#pullrequestreview-423972748
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for your contribution. This looks innocuous enough, but I just wanted to point out that it seems like the binary is deliberately called `nw`, and e.g. in the [Arch PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=newtonwars) this symlink doesn't get made.

I'll leave it open for a day or two to give people a chance to raise concerns, but otherwise I'll merge it after.

Reviewed-by: NickHu <NickHu@users.noreply.github.com>
