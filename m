From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc doesn't build on Raspberry Pi 4
Date: Wed, 23 Sep 2020 19:02:01 +0000
Message-ID: <96154.c697897619@nixpkgs.nixlore.dev>
In-Reply-To: <96154@nixpkgs.nixlore.dev>
References: <96154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96154#issuecomment-697897619
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug report is very confusing to me. According to https://github.com/NixOS/nixpkgs/issues/97407, we cannot even build `ghc` on `aarch64` at the moment. When I try to build `pandoc` on my machine locally, I get a totally different result than what you reported, i.e. my build fails trying to install the ghc-8.6.5 binary for bootstrapping the build of the proper compiler, which would be required to build plenty of packages before we'd get even close to building `trifecta`.
