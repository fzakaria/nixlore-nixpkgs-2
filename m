From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: fix PDF manpage building with -Tpdf/gropdf
Date: Sun, 29 Nov 2020 16:15:02 +0000
Message-ID: <101866.c735417979@nixpkgs.nixlore.dev>
In-Reply-To: <101866@nixpkgs.nixlore.dev>
References: <101866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101866#issuecomment-735417979
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cirno-999 That's the build error you get from running nix-build? Did you make some other local change? Maybe you updated to a new version? It builds fine for me, and this has been in master for a week now so it seems to build fine for everyone.

You could say I made a local change, I defined my own package from the source
I suspect that is because I bypassed the cache, and the nixpkgs groff .tar.gz is cached, but has been changed recently
