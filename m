From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numba: fix cuda path patch
Date: Wed, 23 Aug 2023 06:44:13 +0000
Message-ID: <250181.c1689372657@nixpkgs.nixlore.dev>
In-Reply-To: <250181@nixpkgs.nixlore.dev>
References: <250181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250181#issuecomment-1689372657
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250181 --extra-nixpkgs-config '{ cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
