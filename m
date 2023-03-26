From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Sun, 26 Mar 2023 00:52:03 +0000
Message-ID: <217619.c1483960204@nixpkgs.nixlore.dev>
In-Reply-To: <217619@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#issuecomment-1483960204
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, moved `cuda_cccl` and `cuda_cudart` to `buildInputs` from `nativeBuildInputs`, and changed license from `bsd3` to `unfreeRedistributable`. Running `nixpkgs-review` now!
