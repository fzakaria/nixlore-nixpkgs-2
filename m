From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nccl: 2.16.5-1 -> 2.18.3-1
Date: Fri, 25 Aug 2023 02:31:50 +0000
Message-ID: <250888.c1692669342@nixpkgs.nixlore.dev>
In-Reply-To: <250888@nixpkgs.nixlore.dev>
References: <250888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250888#issuecomment-1692669342
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250888 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist

  19 packages built:

- cudaPackages.nccl
- cudaPackages.nccl-tests
- cudaPackages.nccl.dev
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.torchWithCuda
- python311Packages.torchWithCuda.dev
- python311Packages.torchWithCuda.dist
- python311Packages.torchWithCuda.lib
