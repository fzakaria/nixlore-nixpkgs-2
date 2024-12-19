From: "Shimuuar" <Shimuuar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell infrastructure doesn't include sublibs with cabal
Date: Thu, 19 Dec 2024 08:31:39 +0000
Message-ID: <191481.c2553070470@nixpkgs.nixlore.dev>
In-Reply-To: <191481@nixpkgs.nixlore.dev>
References: <191481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191481#issuecomment-2553070470
X-GitHub-Login: Shimuuar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV  `vector-0.13.2`  (not yet in snapshot) does provide public sublibary. 

It looks like nix is able to build packages which depend on sublibraries. However in environment created using `ghcWithPackage` ghci cannot access sublibraries, cabal build can't find them either.
