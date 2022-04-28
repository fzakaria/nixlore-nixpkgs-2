From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Thu, 28 Apr 2022 10:36:39 +0000
Message-ID: <140271.c1112049378@nixpkgs.nixlore.dev>
In-Reply-To: <140271@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#issuecomment-1112049378
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the latter fails, but I'd blame it on LLVM (need to look tomorrow properly).

Indeed Nix 2.3 still compiles with `pkgsLLVM`/`libcxx`, but latest stable Nix doesn't.

Edit: Fixed in Nix master: https://github.com/NixOS/nix/issues/6458
