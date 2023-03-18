From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.torchvision: switch to `backendStdenv.cc` from `cudatoolkit.cc`
Date: Sat, 18 Mar 2023 21:05:29 +0000
Message-ID: <221898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221898
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the introduction of `backendStdenv` in `cudaPackages` (https://github.com/NixOS/nixpkgs/pull/218265), derivations should use `backendStdenv.cc` instead of `cudatoolkit.cc` to further reduce the usage of the `cudatoolkit` attribute.

https://github.com/NixOS/nixpkgs/blob/7f194c741b122171494cb8852020310fa57a2944/pkgs/development/python-modules/torchvision/default.nix#L68-L69

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221898
