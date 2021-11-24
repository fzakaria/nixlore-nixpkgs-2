From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] haskellPackages: improve LLVM handling for GHC
Date: Wed, 24 Nov 2021 15:12:18 +0000
Message-ID: <147260.c977969442@nixpkgs.nixlore.dev>
In-Reply-To: <147260@nixpkgs.nixlore.dev>
References: <147260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147260#issuecomment-977969442
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly upgrading LLVM to 12 for GHC 8.10.7 doesn't solve some instances of LLVM's `opt` failing during compilation for `aarch64-darwin` that were reported on Matrix. This seems to be happening when compiling `haskellPackages.happy_1_19_12` which is required for ghcjs.
