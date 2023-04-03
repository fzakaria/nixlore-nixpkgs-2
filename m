From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Mon, 03 Apr 2023 15:48:09 +0000
Message-ID: <163878.c1494566861@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#issuecomment-1494566861
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Is there a reason to only target one llvm version?

I'm currently using `mlir` from `llvmPackages_rocm` (effectively llvm15?) for pytorch 2.0, but I understand that the situation is likely to start changing pretty fast


EDIT 2023-04-06: In fact we're going to need `llvmPackages_17` with `mlir` in order to upgrade to https://github.com/ROCmSoftwarePlatform/triton/releases/tag/pytorch-triton-rocm-v2.0.1. Right now we're using LLVM-15 (`llvmPackages_rocm`): https://github.com/NixOS/nixpkgs/pull/222273
