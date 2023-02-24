From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.8.0; rewrite to assist maintainability
Date: Fri, 24 Feb 2023 22:38:11 +0000
Message-ID: <217363.c1444606196@nixpkgs.nixlore.dev>
In-Reply-To: <217363@nixpkgs.nixlore.dev>
References: <217363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217363#issuecomment-1444606196
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217363` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- cudaPackages.cudnn (cudaPackages.cudnn_8_8_0)
- cudaPackages.tensorrt (cudaPackages.tensorrt_8_4_0)
- katagoWithCuda
- python310Packages.TheanoWithCuda
- python310Packages.cupy
- python310Packages.jaxlibWithCuda
- python310Packages.tensorflowWithCuda
- python310Packages.tensorrt
- python310Packages.torchWithCuda
- python311Packages.TheanoWithCuda
- python311Packages.cupy
- python311Packages.jaxlibWithCuda
- python311Packages.tensorrt
