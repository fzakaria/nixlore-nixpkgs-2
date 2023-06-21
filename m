From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Wed, 21 Jun 2023 05:06:58 +0000
Message-ID: <238357.c1600079723@nixpkgs.nixlore.dev>
In-Reply-To: <238357@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#issuecomment-1600079723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed.

> Have you got a method to validate that this won't have infinite recursion once we integrate into the `bootstrap-tools` dependency chain? I'm not sure how to test that

Yes, we can have a test which initializes a completely empty store and does a `nix-instantiate`, like [this](https://github.com/NixOS/nixpkgs/blob/c15d559895812d5cdcbb707215ac75072d56f7fd/lib/tests/release.nix#L44)

> @amjoseph-nixpkgs would you be interested in adding yourself the `minimal-bootstrap` maintainers team as well?

Sure; I probably need to add myself to `maintainer-list.nix` first though.  Procrastination, procrastination...
