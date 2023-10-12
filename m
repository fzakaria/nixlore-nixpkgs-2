From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supersonic: add darwin support
Date: Thu, 12 Oct 2023 11:10:39 +0000
Message-ID: <260484.c1759405067@nixpkgs.nixlore.dev>
In-Reply-To: <260484@nixpkgs.nixlore.dev>
References: <260484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260484#issuecomment-1759405067
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, using 11.0 breaks the `pkgs/by-name` check (because it's `darwin.apple_sdk_11_0.callPackage` instead of just plain `callPackage`). Rock, meet hard place.
> 
> How?

I was apprehensive about passing in the `darwin` directly. That's not usually how I've usually seen it done. Also, using 
`darwin.apple_sdk.callPackage` always strikes me as kind of dodgy for a package that's not darwin-only, hence why I was wondering if there's a better way.
