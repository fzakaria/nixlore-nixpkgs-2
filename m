From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Tue, 08 Feb 2022 22:35:47 +0000
Message-ID: <158669.c1033131853@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1033131853
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe we need to consider to changing the default here? Alternatively are there any downsides to enable dynamic linking in haskellPackages?
> 
> Also, this is already enable in `haskellPackages`, but the `justStaticExecutables` here was messing with it.

Do I understand correctly that upstream changed the default in their cabal file and thus this changed automatically in haskellPackages?

Does this mean that the wrapper package is currently broken on master because it uses justStaticExecutables on a dynamically linked build?
