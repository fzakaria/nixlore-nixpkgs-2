From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.simple-salesforce: add zeep to propagatedBuildInputs
Date: Wed, 13 Apr 2022 09:12:41 +0000
Message-ID: <168460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168460
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building simple-salesforce failes with

    Executing pipInstallPhase
    /build/source/dist /build/source
    Processing ./simple_salesforce-1.11.6-py2.py3-none-any.whl
    ERROR: Could not find a version that satisfies the requirement zeep (from simple-salesforce) (from versions: none)
    ERROR: No matching distribution found for zeep

This fixes the build.

cc @costrouc 

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168460
base-commit: ce75dc584d23cbeb9c8748e4db03a236ad3afaa8
