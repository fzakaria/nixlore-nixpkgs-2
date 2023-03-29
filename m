From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 29 Mar 2023 17:45:36 +0000
Message-ID: <218870.c1489039585@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1489039585
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Such as lispPackages = lib.warn "lispPackages was replaced" lispPackages_obsolete in aliases.nix. This would evolve into lispPackages = throw "lispPackages was removed" in the next release.

Sounds good!

> Are there any features of the current implementation that the new one doesn't support?

I do use esoteric weirdness where you can extract the knowledge how `--eval`/`--load` arguments differ between the implementations, it shouldn't take _long_ to fix, but nominally it is a feature difference.
