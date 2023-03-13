From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Mon, 13 Mar 2023 21:07:00 +0000
Message-ID: <218166.c1466957750@nixpkgs.nixlore.dev>
In-Reply-To: <218166@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#issuecomment-1466957750
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm nixpkgs-review is not happy for some reason:
```
error: attribute 'torch' missing

       at /home/sam.ainsworth/.cache/nixpkgs-review/pr-218166-2/nixpkgs/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix:13:12:

           12|   inherit (lib) lists strings;
           13|   inherit (pythonPackages.torch) cudaPackages cudaSupport;
             |            ^
           14|   inherit (cudaPackages) cudaFlags cudatoolkit;
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/7cmyqf2hzimhbavnp7glp5jig18inndl-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpiehc2x2r; }) failed to run, /tmp/tmpiehc2x2r was stored inspection
https://github.com/NixOS/nixpkgs/pull/218166 failed to build
```
