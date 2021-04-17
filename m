From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_12.llvm fails to build on wendy
Date: Sat, 17 Apr 2021 01:22:32 +0000
Message-ID: <119673.c821743707@nixpkgs.nixlore.dev>
In-Reply-To: <119673@nixpkgs.nixlore.dev>
References: <119673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119673#issuecomment-821743707
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this probably affects other LLVM versions as well, but they have current versions in the cache. If wendy rebuilds the other packages (e.g. stdenv bump or something), they'll likely start failing as well.
