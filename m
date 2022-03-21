From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make cudatoolkit 11.x and cudnn 8.x the default major versions [WIP]
Date: Mon, 21 Mar 2022 22:28:35 +0000
Message-ID: <164820.c1074483903@nixpkgs.nixlore.dev>
In-Reply-To: <164820@nixpkgs.nixlore.dev>
References: <164820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164820#issuecomment-1074483903
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like CUDA 10.2 was technically already supposed to be the lower bound for pytorch v1.10

https://github.com/pytorch/pytorch/blob/v1.10.0/README.md#from-source

> * [NVIDIA CUDA](https://developer.nvidia.com/cuda-downloads) 10.2 or above
> * [NVIDIA cuDNN](https://developer.nvidia.com/cudnn) v7 or above
> * [Compiler](https://gist.github.com/ax3l/9489132) compatible with CUDA Note: You could refer to the [cuDNN Support Matrix](https://docs.nvidia.com/deeplearning/cudnn/pdf/cuDNN-Support-Matrix.pdf) for cuDNN versions with the various supported CUDA, CUDA driver and NVIDIA hardwares
