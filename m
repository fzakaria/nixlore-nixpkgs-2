From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 0ad: fix build by using gcc9Stdenv
Date: Wed, 20 Jan 2021 16:17:06 +0000
Message-ID: <108761.c763746538@nixpkgs.nixlore.dev>
In-Reply-To: <108761@nixpkgs.nixlore.dev>
References: <108761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108761#issuecomment-763746538
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's weird. When I run `NIXPKGS_ALLOW_INSECURE=1 NIX_PATH=nixpkgs=$PWD nix-build -A zeroad` in a nixpkgs checkout of this branch the build succeeds.

Edit: When rebasing master I get the same error. I'll look into it.
