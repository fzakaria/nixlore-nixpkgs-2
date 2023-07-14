From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightgbm: 3.3.5 -> 4.1.0
Date: Fri, 14 Jul 2023 03:36:58 +0000
Message-ID: <243385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243385
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updating lightgbm to 4.1.0. The C++ package with and without CUDA/OpenCL support builds. The base R package builds and runs, but GPU support isn't working. I haven't tested other build features yet.

- [Release notes](https://github.com/microsoft/LightGBM/releases/tag/v4.0.0)
- [Release notes](https://github.com/microsoft/LightGBM/releases/tag/v4.1.0)

Any interest in switching the python package to use this as an input, similarly to what's done for xgboost and catboost? @teh, @costrouc, @natsukium

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243385
base-commit: a2e419bead6de37f04e5c21cf496222cab6f3ec5
