From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chex: fix build
Date: Fri, 27 Jan 2023 08:40:47 +0000
Message-ID: <212920.c1406183426@nixpkgs.nixlore.dev>
In-Reply-To: <212920@nixpkgs.nixlore.dev>
References: <212920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212920#issuecomment-1406183426
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

optax is now building, there are some dependency issues for tensorflow which is breaking dalle-mini

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.distrax
- python310Packages.rlax

  5 packages failed to build:

- python310Packages.dalle-mini
- python310Packages.elegy
- python310Packages.flax
- python310Packages.treex
- python310Packages.vqgan-jax

  4 packages built:

- python310Packages.chex
- python310Packages.optax
- python311Packages.chex
- python311Packages.optax
