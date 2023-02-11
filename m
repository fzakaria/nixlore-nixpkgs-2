From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Sat, 11 Feb 2023 16:17:09 +0000
Message-ID: <163878.c1426812409@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#issuecomment-1426812409
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrbutani They're working their way towards using HEAD; they have a PR open to use LLVM 15 here: https://github.com/openai/triton/pull/1070. Both their internal team and the team at Meta want to track HEAD more closely.

I didn't notice that they switched to using their own distribution; that's new!

I've been wallowing in Dockerfiles the past month or two building Magma, PyTorch, TorchVision, and Triton from source. Eventually I broke and have been trying to package it with Nix since. Please let me know if there's anything I can do to help get MLIR with CUDA support in Nixpkgs. I don't want to go back to docker :(
