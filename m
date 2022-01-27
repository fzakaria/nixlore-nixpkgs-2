From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: throw on old override interface
Date: Thu, 27 Jan 2022 23:49:33 +0000
Message-ID: <156971.c1023746296@nixpkgs.nixlore.dev>
In-Reply-To: <156971@nixpkgs.nixlore.dev>
References: <156971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156971#issuecomment-1023746296
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main point about `useLLVM` is that we use that in `stdenv` as well, so I was thinking it would make more sense to go into that direction (because it's much harder to change the name in `stdenv`). For GHC the problem is a bit of course that `useLLVM` doesn't mean we *will* use the LLVM backend…
