From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm: 4.0.1 -> 4.1.0
Date: Wed, 24 Mar 2021 09:26:14 +0000
Message-ID: <117450.c805640565@nixpkgs.nixlore.dev>
In-Reply-To: <117450@nixpkgs.nixlore.dev>
References: <117450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117450#issuecomment-805640565
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117450` at cc852010 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- rocm-opencl-icd
- rocm-opencl-runtime

  1 package failed to build:

- rocm-smi <https://gist.github.com/957eed3cd0d902b5245af5bd3c6ee1bb>

  2 packages skipped due to time constraints:

- rocm-comgr
- rocm-device-libs

  1 package built successfully:

- rocm-cmake

  1 suggestion:

- warning: unused-argument

Unused argument: `buildPythonApplication`.
Near pkgs/tools/system/rocm-smi/default.nix:1:16:
```
  |
1 | { lib, stdenv, buildPythonApplication, fetchFromGitHub, cmake, python3 }:
  |                ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117450` at cc852010 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- rocclr
- rocm-comgr
- rocm-device-libs
- rocm-opencl-icd
- rocm-opencl-runtime
- rocm-runtime

  3 packages built successfully:

- rocm-cmake
- rocm-smi
- rocm-thunk

  1 suggestion:

- warning: unused-argument

Unused argument: `buildPythonApplication`.
Near pkgs/tools/system/rocm-smi/default.nix:1:16:
```
  |
1 | { lib, stdenv, buildPythonApplication, fetchFromGitHub, cmake, python3 }:
  |                ^
```
