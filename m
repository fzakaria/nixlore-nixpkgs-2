From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda_cccl: replace with source builds (long term goal)
Date: Sat, 01 Apr 2023 22:51:49 +0000
Message-ID: <224292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224292
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of `cudaPackages.cuda_cccl` can potentially be reproduced from sources:

- [ ] https://github.com/NixOS/nixpkgs/pull/168380 introduces https://github.com/NVIDIA/thrust
- [ ] CUB is available at https://github.com/NVIDIA/cub, and is built together with thrust in https://github.com/NixOS/nixpkgs/pull/168380
- [ ] NVIDIA might eventually publish libcu++ at https://github.com/NVIDIA/cccl
- [ ] The one remaining missing piece would be nvc++: https://developer.nvidia.com/blog/accelerating-standard-c-with-gpus-using-stdpar/

Thanks @kmittman for the navigation!

EDIT 2023-04-09:

Also cf
- [ ] https://github.com/NVIDIA/NVTX

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224292
