From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.scikit-build: 0.11.1 -> 0.12.0
Date: Thu, 19 Aug 2021 08:13:22 +0000
Message-ID: <134696.c901705907@nixpkgs.nixlore.dev>
In-Reply-To: <134696@nixpkgs.nixlore.dev>
References: <134696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134696#issuecomment-901705907
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134696` at f2b6a2d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- python38Packages.qiskit-aer <https://gist.github.com/88fc6594012eea96d1a2527ae264e889>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/24bc0ab0daebbcb0cffee85db1ad5266>
- python38Packages.qiskit-terra <https://gist.github.com/c727db8d0b02af16324aa75a207f197e>
- python39Packages.qiskit <https://gist.github.com/680fa0366641b35ca534ac502c113742>
- python39Packages.qiskit-aer <https://gist.github.com/316b2a643d3a33706e34d06105e1225e>
- python39Packages.qiskit-aqua <https://gist.github.com/67d094f477c0222d0de6d586d90f516c>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/982fce93ad87a17b9008b3f9f76d079d>
- python39Packages.qiskit-ignis <https://gist.github.com/8395eb260e54abae1bcfadd8f0655aae>
- python39Packages.qiskit-terra <https://gist.github.com/2557bc00b3e3debe621079fa032312d6>

  4 packages skipped due to time constraints:

- python38Packages.pc-ble-driver-py
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis

  8 packages built successfully:

- python38Packages.h3
- python38Packages.line_profiler
- python38Packages.scikit-build
- python38Packages.tweedledum
- python39Packages.h3
- python39Packages.line_profiler
- python39Packages.scikit-build
- python39Packages.tweedledum

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/scikit-build/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
