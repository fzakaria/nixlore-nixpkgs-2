From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hnix fails to build on macOS
Date: Thu, 18 Feb 2021 22:40:14 +0000
Message-ID: <111562.c781682771@nixpkgs.nixlore.dev>
In-Reply-To: <111562@nixpkgs.nixlore.dev>
References: <111562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111562#issuecomment-781682771
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought a bit and started to crank the situation from the Stackage.

`hnix-store-core` a year ago was at once published by someone to the `stackage` and submitted and accepted to the `stackage` LTS.

And the person that submitted it there - never after seems done anything to maintain it.

When we have 3 interlinked projects `hnix{,-store-{core,remote}}`, 2 of them Hackage, one of them somehow got directly into LTS.

Which, you know, created https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=hnix-store-core and so - overloads.

So unwrapping the situation from the Stackage: https://github.com/commercialhaskell/stackage/issues/5872, so the Haskell-Nix & Nixpkgs maintainers would have a much easier time to releasing and supporting the release.

After that again would discuss the expansion of the release team.

After that - we can do &, more importantly, *release* & ship macOS support.

With the CI deployed, the active maintenance, release team and the flowing stream, can promise some attention to macOS.
