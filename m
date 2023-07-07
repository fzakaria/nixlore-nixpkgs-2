From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.diagrams-{pandoc,builder,gtk,cairo}: Fix some packages in the diagrams family
Date: Fri, 07 Jul 2023 23:23:02 +0000
Message-ID: <240399.c1626355455@nixpkgs.nixlore.dev>
In-Reply-To: <240399@nixpkgs.nixlore.dev>
References: <240399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240399#issuecomment-1626355455
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ozkutuk It looks like at least `diagrams-builder` doesn't build because a transitive dependency `diagrams-cairo` is broken when this PR is cherry-picked to the top of `haskell-updates`.

Likely because https://github.com/NixOS/nixpkgs/pull/240387 bumps to LTS-21 / GHC-9.4.

Could you rebase this PR to the top of `haskell-updates` and fix this build problem as well?
