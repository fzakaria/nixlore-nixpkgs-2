From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 18 Sep 2021 14:29:32 +0000
Message-ID: <130441.c922294580@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922294580
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha, with that, `nix-build -A pkgsMusl.haskell.packages.integer-simple.ghc884.hello` works indeed! Whether `buildInputs` or `nativeBuildInputs` I’ll leave to the experts :-)
