From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.watchdog: fix darwin-x86_64 build
Date: Sun, 15 May 2022 21:37:32 +0000
Message-ID: <171388.c1127044244@nixpkgs.nixlore.dev>
In-Reply-To: <171388@nixpkgs.nixlore.dev>
References: <171388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171388#issuecomment-1127044244
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: https://github.com/NixOS/nixpkgs/issues/172160.

Also, as Jon said, please do consider making this an upstream PR and just fetchpatch'ing it. Then hopefully there's no need to update this patch every time the package is updated. Upstream looks quite active so I bet they're willing to take a patch and maybe test it on a Darwin machine.
