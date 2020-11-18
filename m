From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Update Haskell package set to Stackage Nightly (plus other fixes)
Date: Wed, 18 Nov 2020 13:59:38 +0000
Message-ID: <103740.c729695044@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-729695044
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @srid
> 
> neuron isn't building because the following packages are broken on this branch:
> 
>     * `reflex`
> 
>     * `aeson-gadt-th`
> 
>     * `rib-core`
> 
>     * `dependent-sum-aeson-orphans`

I have fixed all of them locally. But most of them with simple dontCheck and doJailbreak, so I want to clean that up and make a pretty PR with patches or at least issues out of it.
