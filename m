From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Mon, 21 Jun 2021 22:17:24 +0000
Message-ID: <127438.c865381317@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-865381317
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cachix 0.6.1 has a changed set of dependencies which is why `overrideSrc` won't work for pulling in the new version temporarily. I guess applying the patch is the most hassle free way forward for now, didn't dabble with it further due to a lack of time though.
