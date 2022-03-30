From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F4_?= =?utf-8?q?=E2=86=92_cudatoolkit=5F11=5F6?=
Date: Wed, 30 Mar 2022 17:59:58 +0000
Message-ID: <165021.c1083446855@nixpkgs.nixlore.dev>
In-Reply-To: <165021@nixpkgs.nixlore.dev>
References: <165021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165021#issuecomment-1083446855
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to get tests on some of these packages? Or is it too difficult because they require special hardware?

It's possible to build CUDA-related packages on machines without GPUs, just not possible to run them. The challenge tends to be that CUDA-related packages are rather massive, eg. pytorch, tensorflow, etc. But in the spirit of developing tests for these packages I created https://github.com/samuela/cuda-nix-testsuite/, which I'm hoping may improve the process for everyone.
