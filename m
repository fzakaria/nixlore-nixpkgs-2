From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update cudatoolkit (11.3/11.4), cuddn and cutensor
Date: Sun, 12 Sep 2021 21:59:09 +0000
Message-ID: <137553.c917717679@nixpkgs.nixlore.dev>
In-Reply-To: <137553@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553#issuecomment-917717679
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137553` at f37414cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages skipped due to time constraints:

- colmapWithCuda
- cudatoolkit_11_0 (cudaPackages.cudatoolkit_11_0)
- cudatoolkit_11_1 (cudaPackages.cudatoolkit_11_1)
- cudatoolkit_11_2 (cudaPackages.cudatoolkit_11_2)
- cudatoolkit_11_3 (cudaPackages.cudatoolkit_11_3)
- cudnn_cudatoolkit_11 (cudnn_cudatoolkit_11_4)
- cudnn_cudatoolkit_11_0
- cudnn_cudatoolkit_11_1
- cudnn_cudatoolkit_11_2
- cudnn_cudatoolkit_11_3
- ...

  2 packages built successfully:

- cudatoolkit_11 (cudaPackages.cudatoolkit_11 ,cudatoolkit_11_4)
- nccl_cudatoolkit_11

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/cudatoolkit/common.nix:239:3:
```
    |
239 |   meta = with lib; {
    |   ^
```
