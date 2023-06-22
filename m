From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torch: incorrect pybind option used during build
Date: Thu, 22 Jun 2023 15:18:52 +0000
Message-ID: <239215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239215
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Instead of setting `USE_SYSTEM_PYBIND11`, we set `USE_SYSTEM_BIND11`:

https://github.com/NixOS/nixpkgs/blob/49b66bd9ef03f97e13b76846a562207c627e790f/pkgs/development/python-modules/torch/default.nix#L223-225

https://github.com/pytorch/pytorch/blob/0d653730ce4314c4c48da0e336c1e1c6259ada28/CMakeLists.txt#L404

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239215
