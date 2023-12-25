From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Mon, 25 Dec 2023 10:55:40 +0000
Message-ID: <251687.c1868926632@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1868926632
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks folks for repack such a "interesting" program!

I tried the current PR.
I needed to remove the patch `./0002-don-t-ignore-config-s-httpAddress.patch` mention by @michaelshmitty .
Otherwise it didn't build with an error.

I rebased the branch to nixos-23.11 for having it up to date, but mostly irrelevant for this PR.
here: https://git.o-g.at/nixpkg/nixpkgs/src/branch/cryptpad_tuxcoder

tested on x86_64

Edit:
Ah oversaw that there is a flake package.
will use that :)
https://github.com/michaelshmitty/cryptpad-flake
