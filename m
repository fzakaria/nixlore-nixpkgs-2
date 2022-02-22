From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Feb 2022 11:12:53 +0000
Message-ID: <160733.c1047687424@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1047687424
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we could be able to update `elmPackages.elm` to build with 9.x.x We will need to explicitly set ghc 8.10.7 there.

That's a good hint, thanks! Also has the benefit that it'll enforce some base packages to work in the 8.10.7 set, so it'll stay usable longer hopefully. Do you know if there's any plans to migrate to 9.0 at some point on upstream's side?
