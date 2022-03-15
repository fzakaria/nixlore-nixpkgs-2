From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm.llvm: don't build shared libs
Date: Tue, 15 Mar 2022 09:39:58 +0000
Message-ID: <163698.c1067761488@nixpkgs.nixlore.dev>
In-Reply-To: <163698@nixpkgs.nixlore.dev>
References: <163698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163698#issuecomment-1067761488
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! This looks like a good change.
It probably makes sense to link mesas llvm statically too, apparently there exist games that link to llvm, which then fails for the same reason (two different llvm versions, one from the game, one from mesa) (mentioned by a mesa developer here: https://www.jlekstrand.net/jason/blog/2022/01/in-defense-of-nir/).
