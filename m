From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] numba: fix cuda path patch
Date: Fri, 18 Aug 2023 13:32:47 +0000
Message-ID: <249957.c1683928573@nixpkgs.nixlore.dev>
In-Reply-To: <249957@nixpkgs.nixlore.dev>
References: <249957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249957#issuecomment-1683928573
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249957 --extra-nixpkgs-config '{ cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
