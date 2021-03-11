From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qtah*: Fix build and mark as unbroken
Date: Thu, 11 Mar 2021 02:21:06 +0000
Message-ID: <114791.c796380901@nixpkgs.nixlore.dev>
In-Reply-To: <114791@nixpkgs.nixlore.dev>
References: <114791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114791#issuecomment-796380901
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible to pass `nativeBuildInputs` to the Haskell `mkDerivation` directly unfortunately, that's why I suggested `buildTools` as it seems like the most general parameter to the [builder](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix) that ends up in nativeBuildInputs.

I'm fine with either though and am good with this once the merge conflicts are resolved.
