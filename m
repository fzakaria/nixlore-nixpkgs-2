From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: statically link against magma
Date: Tue, 20 Jun 2023 13:35:20 +0000
Message-ID: <238465.c1598805374@nixpkgs.nixlore.dev>
In-Reply-To: <238465@nixpkgs.nixlore.dev>
References: <238465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238465#issuecomment-1598805374
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238465 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- magma-cuda-static
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
