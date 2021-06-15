From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation package sets should be named based on the platform config
Date: Tue, 15 Jun 2021 14:59:34 +0000
Message-ID: <126949.c861573375@nixpkgs.nixlore.dev>
In-Reply-To: <126949@nixpkgs.nixlore.dev>
References: <126949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126949#issuecomment-861573375
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, the nixpkgs platform is richer — we can encode the usage of completely different toolchains via nixpkgs platforms: using LLVM, ld.gold over plain bfd ld etc.

Maybe we could have a function under `pkgsCross` that uses the default parsing mechanism: `pkgsCross.forConfig "<triple>"`?
