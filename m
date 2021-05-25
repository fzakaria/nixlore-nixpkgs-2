From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: 1.6.0 -> 1.8.0
Date: Tue, 25 May 2021 05:00:37 +0000
Message-ID: <124329.c847531084@nixpkgs.nixlore.dev>
In-Reply-To: <124329@nixpkgs.nixlore.dev>
References: <124329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124329#issuecomment-847531084
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124329` at 8e0a186f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  2 packages skipped due to time constraints:

- python38Packages.mxnet
- python39Packages.mxnet

  1 package built successfully:

- mxnet

  2 suggestions:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/applications/science/math/mxnet/default.nix:5:3:
```
  |
5 | , bash
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/science/math/mxnet/default.nix:58:0:
```
   |
58 |     description = "Lightweight, Portable, Flexible Distributed/Mobile Deep Learning with Dynamic, Mutation-aware Dataflow Dep Scheduler";
   | ^
```
