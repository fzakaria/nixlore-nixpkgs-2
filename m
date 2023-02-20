From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.8.0; rewrite to assist maintainability
Date: Mon, 20 Feb 2023 22:41:13 +0000
Message-ID: <217363.c1437639279@nixpkgs.nixlore.dev>
In-Reply-To: <217363@nixpkgs.nixlore.dev>
References: <217363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217363#issuecomment-1437639279
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217363` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.tensorflowWithCuda
- python311Packages.tensorrt

  12 packages built:

- cudaPackages.cudnn
- cudaPackages.cudnn_8_7_0
- cudaPackages.tensorrt
- katagoWithCuda
- python310Packages.TheanoWithCuda
- python310Packages.cupy
- python310Packages.jaxlibWithCuda
- python310Packages.tensorrt
- python310Packages.torchWithCuda
- python311Packages.TheanoWithCuda
- python311Packages.cupy
- python311Packages.jaxlibWithCuda
