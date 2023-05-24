From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn: version bumps; remove patch from name
Date: Wed, 24 May 2023 20:19:32 +0000
Message-ID: <233851.c1561875124@nixpkgs.nixlore.dev>
In-Reply-To: <233851@nixpkgs.nixlore.dev>
References: <233851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233851#issuecomment-1561875124
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233851 --extra-nixpkgs-config '{ config = { allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

Look pretty much like expected; I don't have TensorRT locally so those are expected to fail.

  4 packages marked as broken and skipped:

- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist

  13 packages failed to build:

- cudaPackages.tensorrt (cudaPackages.tensorrt_8_5_3)
- cudaPackages.tensorrt.dev (cudaPackages.tensorrt_8_5_3.dev)
- cudaPackages.tensorrt_8_5_1
- cudaPackages.tensorrt_8_5_1.dev
- cudaPackages.tensorrt_8_5_2
- cudaPackages.tensorrt_8_5_2.dev
- cudaPackages.tensorrt_8_6_0
- cudaPackages.tensorrt_8_6_0.dev
- katagoTensorRT
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist

  21 packages built:

- cudaPackages.cudnn (cudaPackages.cudnn_8_9)
- cudaPackages.cudnn_8_4
- cudaPackages.cudnn_8_5
- cudaPackages.cudnn_8_6
- cudaPackages.cudnn_8_7
- cudaPackages.cudnn_8_8
- katagoWithCuda
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
