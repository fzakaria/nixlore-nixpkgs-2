From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasionally, buildNpmPackage fails to download node_modules
Date: Fri, 29 Sep 2023 02:45:43 +0000
Message-ID: <257805.c1740238823@nixpkgs.nixlore.dev>
In-Reply-To: <257805@nixpkgs.nixlore.dev>
References: <257805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257805#issuecomment-1740238823
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same problem with prefetch-npm-deps. If I run it with `NIX_BUILD_CORES=1`, it seems to work (or at least work more often).
