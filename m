From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Thu, 02 Feb 2023 20:35:36 +0000
Message-ID: <181242.c1414340865@nixpkgs.nixlore.dev>
In-Reply-To: <181242@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#issuecomment-1414340865
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal2nix` also depends on `Cabal`, but supports all GHC versions in nixpkgs – it's just a matter of doing a bit of legwork and adding a bit of CPP here and there – which is easier to maintain than this.

In any case, maybe things are easier now with Stackage LTS 20 – I think the main problem is the `autodocodec` universe.
