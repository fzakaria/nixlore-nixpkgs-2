From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: init 2.7.1; migrate to cudaPackages
Date: Tue, 21 Feb 2023 04:25:53 +0000
Message-ID: <217410.c1437842062@nixpkgs.nixlore.dev>
In-Reply-To: <217410@nixpkgs.nixlore.dev>
References: <217410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217410#issuecomment-1437842062
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217410` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- magma-hip
- python310Packages.torchWithRocm

  2 packages built:

- magma (magma-cuda)
- python310Packages.torchWithCuda
