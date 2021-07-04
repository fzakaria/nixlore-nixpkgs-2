From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC does not build with musl (ZuriHac 2021 edition)
Date: Sun, 04 Jul 2021 19:21:16 +0000
Message-ID: <129247.c873647103@nixpkgs.nixlore.dev>
In-Reply-To: <129247@nixpkgs.nixlore.dev>
References: <129247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129247#issuecomment-873647103
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An always-green Hydra that builds pkgsMusl.ghc would have saved multiple workdays of multiple people here.

Feel free to add that to `pkgs/top-level/release-haskell.nix` as soon as its working again. We already have some CI for `pkgsStatic.haskellPackages` in there (with a dedicated aggregate job set).
