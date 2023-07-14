From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Fri, 14 Jul 2023 04:07:49 +0000
Message-ID: <233581.c1635238377@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1635238377
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that I'm able to run my default test at [nix-cuda-test](https://github.com/connorbaker/nix-cuda-test) with

```bash
nix develop .#nix-cuda-test --override-input nixpkgs "github:SomeoneSerge/nixpkgs/CUDAToolkit_ROOT" --command -- python3 -m nix_cuda_test
```
