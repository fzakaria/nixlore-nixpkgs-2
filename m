From: "yannickloth" <yannickloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add a package for SoftMaker Office 2018
Date: Thu, 27 May 2021 15:04:55 +0000
Message-ID: <124592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124592
X-GitHub-Login: yannickloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
SoftMaker Office is available in different versions (2012, 2016, 2018, 2021), and users who own a license for an older version need to be able to install the older version. Here, I have added a package for the latest (and probably final) version SoftMaker Office 2018, which is differentiated from the latest version by containing the reference to the version '2018' in the package name.
The .nix script for the new package is the same as for the latest version, just with changed version numbers and sha256 hash.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I have tested the three applications on nixos 20.09, everything seems to be working fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124592
base-commit: d8638f1c7f57ab06e11575ac80868c9adeee4068
