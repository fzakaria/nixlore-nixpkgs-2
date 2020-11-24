From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8102: bootstrap with ghc8102BinaryMinimal on aarch32
Date: Tue, 24 Nov 2020 11:06:04 +0000
Message-ID: <104683.c732832318@nixpkgs.nixlore.dev>
In-Reply-To: <104683@nixpkgs.nixlore.dev>
References: <104683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104683#issuecomment-732832318
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to do this on my `arvm7l` system but using `packages.ghc8102Binary` not `Minimal` variant which should work I guess.

Like you can just use `packages.ghc8102Binary` as your `haskellPackages` but it's nice to be able to bootstrap on armv7l as well and not having to carry overrides around.

I can re-test later to make sure it's still the case and that it works with `Minimal` as well.

This needs a more descriptive commit message tho, something like `ghc8102: bootstrap with ghc8102BinaryMinimal on aarch32`
