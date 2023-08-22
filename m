From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Tue, 22 Aug 2023 18:40:13 +0000
Message-ID: <217619.c1688727068@nixpkgs.nixlore.dev>
In-Reply-To: <217619@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#issuecomment-1688727068
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, updated, and added more notes about what it's fixing.

Testing with a super simple test suite built around `nccl-tests`: https://github.com/ConnorBaker/nix-cuda-test

```bash
nix build -L --override-input nixpkgs github:nixos/nixpkgs/pull/217619/head github:ConnorBaker/nix-cuda-test/3074628f4a0ece4928e032f9e2f2f1307b6ed22d#nccl-test-suite
```

Seemed to work for me, though it's just one device.

https://gist.github.com/ConnorBaker/ea3c49e23c1eaf2544fe97ae6fdd67a5
