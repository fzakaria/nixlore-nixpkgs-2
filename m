From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: Do not force ibus input method module on GTK
Date: Sat, 15 Jul 2023 04:18:43 +0000
Message-ID: <201815.r1531266278@nixpkgs.nixlore.dev>
In-Reply-To: <201815@nixpkgs.nixlore.dev>
References: <201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201815#pullrequestreview-1531266278
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like this line was [added years ago (2015) as boilerplate](https://github.com/NixOS/nixpkgs/commit/f222abea4465e9fe62c49214c4c238e0d66bca35), but probably shouldn't have been added, since GTK had code to detect and automatically use ibus since 2013. Even other distros like [Ubuntu back in 2020](https://discourse.ubuntu.com/t/ibus-no-more-gtk-im-module-ibus/17727) recognised that setting this was not beneficial and instead lead to more issues, e.g. crashes in ibus.

Approving as this should have been long removed.

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
