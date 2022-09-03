From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mkCoqDerivation: add a lib.overrideCoqDerivation function
Date: Sat, 03 Sep 2022 13:38:56 +0000
Message-ID: <188766.c1236122489@nixpkgs.nixlore.dev>
In-Reply-To: <188766@nixpkgs.nixlore.dev>
References: <188766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188766#issuecomment-1236122489
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t see any use case yet, but it certainly causes no harm.

You mean use-cases for `overrideCoqDerivation` within Nixpkgs?  Yeah, I agree that there are likely none, since all the current derivations for Coq packages are written by hand, right?  There would be no need to use `overrideCoqDerivation` since you could just edit the underlying derivation.

However, a function like `overrideCoqDerivation` would be pretty helpful for end-users.  It is very similar to Haskell's `overrideCabal`, or Python's `.overridePythonAttrs`, which both see a lot of use in end-user's Nix configurations.
