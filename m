From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pam: fix build
Date: Wed, 28 Apr 2021 20:50:56 +0000
Message-ID: <121049.c828770173@nixpkgs.nixlore.dev>
In-Reply-To: <121049@nixpkgs.nixlore.dev>
References: <121049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121049#issuecomment-828770173
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see! This is an issue of `cabal2nix` not matching the library mentioned in the cabal file with the attribute name in nixpkgs. Do you know what the package listed is in the cabal file? We can hopefully fix this in cabal2nix then.
