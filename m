From: "jali-clarke" <jali-clarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal repl with `-fobject-code` on M1 broken
Date: Sun, 03 Apr 2022 16:44:51 +0000
Message-ID: <166911.c1086905095@nixpkgs.nixlore.dev>
In-Reply-To: <166911@nixpkgs.nixlore.dev>
References: <166911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166911#issuecomment-1086905095
X-GitHub-Login: jali-clarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GHC version doesn't seem to matter, same issue occurs with 9.2.1

also occurs with 9.0.2 and 8.10.7-binary (attr `ghc8107Binary`).  above is for branch `nixos-unstable` commit `710fed5a2483f945b14f4a58af2cd3676b42d8c8` (from https://github.com/zwilias/cabal-repl-m1-repro/blob/main/flake.lock)
