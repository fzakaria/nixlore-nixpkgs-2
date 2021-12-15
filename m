From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.21.2 -> 1.0.1
Date: Wed, 15 Dec 2021 14:52:24 +0000
Message-ID: <150807.c994866808@nixpkgs.nixlore.dev>
In-Reply-To: <150807@nixpkgs.nixlore.dev>
References: <150807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150807#issuecomment-994866808
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another way to update a hash is to substitute the `sha256` with `lib.fakeSha256` and try to build it with `nix-build -A beamPackages.hex`. This will download the new version and error out showing what the hash should be, so you can substitute it in your package.

Thanks. I know this trick / hack.
In this case where I'm not able to build because rebuilding the world of 420  derivations take too long - that doesn't work out.
