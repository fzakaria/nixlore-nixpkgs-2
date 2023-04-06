From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 13:24:01 +0000
Message-ID: <224986.c1499060177@nixpkgs.nixlore.dev>
In-Reply-To: <224986@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986#issuecomment-1499060177
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224986 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- cudaPackages.tensorrt
- cudaPackages.tensorrt.dev
- python310Packages.tensorrt
- python310Packages.tensorrt.dist
- python310Packages.theanoWithCuda
- python310Packages.theanoWithCuda.dist
- python311Packages.tensorrt
- python311Packages.tensorrt.dist
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- truecrack-cuda

  52 packages built:

- caffeWithCuda
- caffeWithCuda.bin
- colmapWithCuda
- cudaPackages.cudatoolkit
- cudaPackages.cudatoolkit.doc
- cudaPackages.cudatoolkit.lib
- cudaPackages.cutensor
- cudaPackages.cutensor.dev
- forge
- gpu-burn
- gpu-screen-recorder
- gpu-screen-recorder-gtk
- gromacsCudaMpi
- gwe
- hip-nvidia
- hip-nvidia.doc
- katagoWithCuda
- librealsenseWithCuda
- librealsenseWithCuda.dev
- nvtop
- nvtop-nvidia
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.cupy
- python310Packages.cupy.dist
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.numbaWithCuda
- python310Packages.numbaWithCuda.dist
- python310Packages.pycuda
- python310Packages.pycuda.dist
- python310Packages.pynvml
- python310Packages.pynvml.dist
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python311Packages.cupy
- python311Packages.cupy.dist
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- xgboostWithCuda
- xpraWithNvenc
- xpraWithNvenc.dist
