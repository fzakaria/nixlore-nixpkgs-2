From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.3 -> 1.4
Date: Fri, 18 Sep 2020 10:20:07 +0000
Message-ID: <98199.c694785938@nixpkgs.nixlore.dev>
In-Reply-To: <98199@nixpkgs.nixlore.dev>
References: <98199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98199#issuecomment-694785938
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed `generic` here: https://github.com/effectfully/Generic/pull/6

Maybe it gets released soon.

> I'm not sure it's usual to have a test like this, but if we did perhaps it should be a standard library test rather than an agda test

I'm also not sure, but it doesn't seem wasteful to me. The packages need to be built anyways for the cache, and it would be nice to have some signal if something breaks. In Haskell, this is done by stackage. I'm imagining that nixpkgs could step in for the corresponding task in the Agda world. Given that it's just a handful curated packages, it seems feasible.

Anyways, I guess it's a separate issue. I opened one: https://github.com/NixOS/nixpkgs/issues/98209
