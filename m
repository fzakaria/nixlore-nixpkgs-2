From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross.nix: fix cross bootstrap tools eval
Date: Wed, 08 Jun 2022 15:30:53 +0000
Message-ID: <176901.c1150073306@nixpkgs.nixlore.dev>
In-Reply-To: <176901@nixpkgs.nixlore.dev>
References: <176901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176901#issuecomment-1150073306
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather not use `pkgsCross`. I don't really like `pkgsCross` in general -- it is very gross it is *part* of the package set and not some out of band convenience.

If we want some sort of memoization maybe we can factor that out, e.g. into a new `pkgs/top-level/memoized.nix`?
