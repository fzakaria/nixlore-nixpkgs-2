From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: move `addBuildInputs` helper to call-site
Date: Tue, 01 Aug 2023 18:19:29 +0000
Message-ID: <246621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246621
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be inlined into the call-site: `pkgs/development/compilers/cudatoolkit/redist/overrides.nix`.

https://github.com/NixOS/nixpkgs/blob/82b98eb23fbdc46226bd3cc0b9632a31361d2090/pkgs/top-level/cuda-packages.nix#L17-L19

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246621
