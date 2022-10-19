From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell development shells are not very useful
Date: Wed, 19 Oct 2022 14:22:57 +0000
Message-ID: <196753.c1284100382@nixpkgs.nixlore.dev>
In-Reply-To: <196753@nixpkgs.nixlore.dev>
References: <196753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196753#issuecomment-1284100382
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing such detailed answers to such an underspecified question! It seems like both `foo.env` and `shellFor` do what I want (use Nix for dependencies) and I can add `cabal-install` to the build inputs so this is good.

`developPackage` doesn't seem to use `ghcWithPackages` so it still runs into missing `pkg-config` stuff when trying to build a package depending on e.g. `gnuidn`.

Agreed that there's no bug here, just needs better documentation.
