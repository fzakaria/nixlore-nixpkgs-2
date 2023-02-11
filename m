From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Sat, 11 Feb 2023 04:17:26 +0000
Message-ID: <163878.c1426608589@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#issuecomment-1426608589
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that Triton (https://github.com/openai/triton) needs MLIR and Torch 2.0 will make use of Triton for its `torch.compile` feature, this would be wonderful to have. I'm trying to package MLIR myself and just found this PR. I'll take a look at it tomorrow to see what I can do with it.

@rrbutani any thoughts from your recent updates to `llvmPackages`? I notice that the `rocm` folder provides a derivation to build MLIR -- it would be nice to have the ability to build the main derivation with CUDA support.
