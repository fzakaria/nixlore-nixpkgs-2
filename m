From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] haskellPackages: ghc 8.10.4 -> 8.10.6
Date: Wed, 18 Aug 2021 19:35:52 +0000
Message-ID: <134317.c901377174@nixpkgs.nixlore.dev>
In-Reply-To: <134317@nixpkgs.nixlore.dev>
References: <134317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134317#issuecomment-901377174
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Upstream bug in binutils <https://sourceware.org/bugzilla/show_bug.cgi?id=22914>
* Upstream fix <https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=6c04fd9b2fb4396c0189cb414ce598161ac8673e>

TL;DR Fixed in binutils 2.36, we are on 2.35; if we want to get rid of this urgently then we'd have to cherry-pick the patch.

Edit: See <https://github.com/NixOS/nixpkgs/issues/134700>
