From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Wed, 14 Dec 2022 10:52:18 +0000
Message-ID: <202022.c1350907019@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1350907019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `elmPackages` stuff should not be impacted by upgrade since we build with specific ghc version.

It was affected due to changes in overrides and/or a hackage update, but we've fixed those problems.
