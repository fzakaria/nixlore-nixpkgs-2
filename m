From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.0.5, 8.2.4, 8.7.0; update 8.3.2 -> 8.3.3, 8.4.0 -> 8.4.1
Date: Sat, 11 Feb 2023 06:22:26 +0000
Message-ID: <215578.c1426633228@nixpkgs.nixlore.dev>
In-Reply-To: <215578@nixpkgs.nixlore.dev>
References: <215578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215578#issuecomment-1426633228
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215578` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python310Packages.caffeWithCuda

  4 packages failed to build:

- caffeWithCuda
- cudaPackages.tensorrt (cudaPackages.tensorrt_8_4_0)
- python310Packages.tensorrt
- python311Packages.tensorrt

  11 packages built:

- cudaPackages.cudnn (cudaPackages.cudnn_8_7_0)
- cudaPackages.cudnn_8_4_1
- katagoWithCuda
- python310Packages.TheanoWithCuda
- python310Packages.cupy
- python310Packages.jaxlibWithCuda
- python310Packages.tensorflowWithCuda
- python310Packages.torchWithCuda
- python311Packages.TheanoWithCuda
- python311Packages.cupy
- python311Packages.jaxlibWithCuda
