From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.10.2 -> 1.11.3
Date: Sun, 08 Jan 2023 08:52:44 +0000
Message-ID: <209591.c1374764471@nixpkgs.nixlore.dev>
In-Reply-To: <209591@nixpkgs.nixlore.dev>
References: <209591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209591#issuecomment-1374764471
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 209591` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 test built:

- nixosTests.paperless

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixosTests.paperless:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.
