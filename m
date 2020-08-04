From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Getting GhcLibWays: command not found when crossbuilding a haskell package
Date: Tue, 04 Aug 2020 10:01:00 +0000
Message-ID: <94649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94649
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using ` run: nix-build -j4 --option system aarch64-linux --option sandbox false --extra-platforms aarch64-linux shell.nix` with checked out `refs/heads/master` of https://github.com/srid/neuron (https://github.com/srid/neuron/commit/b400d90d59f6a4fd32e832569bc9bd212fe2ae45)

**To Reproduce**
Steps to reproduce the behavior:
Run the github action https://github.com/573/neuron-archived/actions/runs/194557289

**Expected behavior**
The build should succeed as it does regarding the nightly build (https://github.com/srid/neuron/releases/tag/nightly)

**Additional context**
Locally I was able to circumvent the error by using ghc883 instead of ghc884.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94649
