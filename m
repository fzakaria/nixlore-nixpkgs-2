From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hnix fails to build on macOS
Date: Sat, 13 Feb 2021 11:49:41 +0000
Message-ID: <111562.c778605965@nixpkgs.nixlore.dev>
In-Reply-To: <111562@nixpkgs.nixlore.dev>
References: <111562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111562#issuecomment-778605965
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.

HNix-Store-Core project test suite uses `/proc`, and macOS has no `/proc` https://github.com/haskell-nix/hnix-store/issues/109.

Lets say, HNix-Store-* is still improving the maintenance situation in it: https://matrix.hackage.haskell.org/#/package/hnix-store-core.
Need some time how to carefully figure out how to unwrap the situation in it.
