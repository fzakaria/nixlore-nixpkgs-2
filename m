From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: unbreak the build by dropping a (by now) unnecessary patch
Date: Wed, 17 Feb 2021 12:51:19 +0000
Message-ID: <113396.c780535011@nixpkgs.nixlore.dev>
In-Reply-To: <113396@nixpkgs.nixlore.dev>
References: <113396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113396#issuecomment-780535011
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need `agda` urgently, `nix-shell -p agda -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/haskell-updates.tar.gz` should work.
