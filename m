From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: 2.1.0 -> 2.2.0
Date: Sun, 25 Aug 2024 05:16:30 +0000
Message-ID: <261033.c2308659108@nixpkgs.nixlore.dev>
In-Reply-To: <261033@nixpkgs.nixlore.dev>
References: <261033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261033#issuecomment-2308659108
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261033` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- openmvg
- python310Packages.opensfm
- python310Packages.opensfm.dist
- python311Packages.opensfm
- python311Packages.opensfm.dist

  1 package failed to build:

- openmvs

  6 packages built:

- ceres-solver
- ceres-solver.dev
- openturns
- python310Packages.openturns
- python311Packages.openturns
- xfitter

openvms error:
```
openmvs> Test project /tmp/nix-build-openmvs-2.2.0.drv-0/source/build
openmvs>     Start 1: UnitTests
openmvs>     Start 2: PipelineTest
openmvs> 1/2 Test #1: UnitTests ........................   Passed   20.31 sec
openmvs> 2/2 Test #2: PipelineTest .....................***Exception: SegFault 40.03 sec
openmvs> 04:54:43 [App     ] Camera model loaded: platform 0; camera  0; f 1.051x1.051; poses 4
openmvs> 04:54:43 [App     ] Scene loaded from interface format (3ms):
openmvs>        4 images (4 calibrated) with a total of 1.17 MPixels (0.29 MPixels/image)
openmvs>        2663 points, 0 vertices, 0 faces
openmvs> 04:54:43 [App     ] Preparing images for dense reconstruction completed: 4 images (10ms)
openmvs> 04:54:43 [App     ] Selecting images for dense reconstruction completed: 4 images (0ms)
openmvs> Estimated depth-maps 4 (100%, 11s924ms)
openmvs> Geometric-consistent estimated depth-maps 4 (100%, 3s129ms)
openmvs> Geometric-consistent estimated depth-maps 4 (100%, 3s190ms)
openmvs> Filtered depth-maps 4 (100%, 183ms)
openmvs> Fused depth-maps 4 (100%, 203ms)
openmvs> 04:55:01 [App     ] Depth-maps fused and filtered: 4 depth-maps, 817033 depths, 225370 points (28%%) (210ms)
openmvs> Points inserted 225370 (100%, 968ms)
openmvs> 50% tests passed, 1 tests failed out of 2
openmvs> Total Test time (real) =  40.04 sec
openmvs> The following tests FAILED:
openmvs>          2 - PipelineTest (SEGFAULT)
openmvs> Errors while running CTest
error: builder for '/nix/store/x2njivz2zvs2mkh398f4p4lgn19da0jj-openmvs-2.2.0.drv' failed with exit code 8
```
