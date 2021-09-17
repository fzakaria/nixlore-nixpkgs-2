From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: fix build
Date: Fri, 17 Sep 2021 17:00:47 +0000
Message-ID: <138231.c921946175@nixpkgs.nixlore.dev>
In-Reply-To: <138231@nixpkgs.nixlore.dev>
References: <138231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138231#issuecomment-921946175
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138231` at 810e595e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- forge <https://gist.github.com/24e39edf94a915d21dc0ff2a26b20efd>
- truecrack-cuda <https://gist.github.com/8acd69062700c3c8d8f36f1d982b72c3>

  41 packages skipped due to time constraints:

- colmapWithCuda
- cudatoolkit_10_0 (cudaPackages.cudatoolkit_10_0)
- cudatoolkit_10_1 (cudaPackages.cudatoolkit_10_1)
- cudatoolkit_11 (cudaPackages.cudatoolkit_11 ,cudatoolkit_11_2)
- cudatoolkit_11_0 (cudaPackages.cudatoolkit_11_0)
- cudatoolkit_11_1 (cudaPackages.cudatoolkit_11_1)
- cudnn (cudnn_cudatoolkit_10 ,cudnn_cudatoolkit_10_2)
- cudnn_cudatoolkit_10_0
- cudnn_cudatoolkit_10_1
- cudnn_cudatoolkit_11 (cudnn_cudatoolkit_11_2)
- ...

  3 packages built successfully:

- cudatoolkit (cudaPackages.cudatoolkit_10 ,cudatoolkit_10 ,cudatoolkit_10_2)
- nccl (nccl_cudatoolkit_10)
- nvtop

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
