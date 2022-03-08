From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Tue, 08 Mar 2022 11:58:21 +0000
Message-ID: <162374.c1061702226@nixpkgs.nixlore.dev>
In-Reply-To: <162374@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#issuecomment-1061702226
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, I'll try to have a final look soon. A small request: Could you use `haskellPackages.mkDerivation` over `haskell-generic-builder` in the commit message? I'd like to have correspondence to an attribute where possible. Rebasing on haskell-updates would be useful anyways, so CI wouldn't be broken by an unrelated problem.
