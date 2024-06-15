From: "bacchanalia" <bacchanalia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Sat, 15 Jun 2024 00:17:40 +0000
Message-ID: <149692.c2168961232@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-2168961232
X-GitHub-Login: bacchanalia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note to anyone thinking of using `-fwhole-archive-hs-libs` as a workaround: the debug symbols in the executable will cause the build dependencies to also be added as runtime dependencies by nix.
