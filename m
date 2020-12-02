From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: stable file ordering for sdist
Date: Wed, 02 Dec 2020 19:49:51 +0000
Message-ID: <105680.c737456868@nixpkgs.nixlore.dev>
In-Reply-To: <105680@nixpkgs.nixlore.dev>
References: <105680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105680#issuecomment-737456868
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SOURCE_DATE_EPOCH is not set in the nix-shell environment so we could rely on that to conditionally activate both flags.

Then `IN_NIX_SHELL` is better I think. Ugly though. With these kind of hacks it makes more sense to make the whole setuphook machinery optional when `IN_NIX_SHELL`, which of course defies the point when you want a build environment.
