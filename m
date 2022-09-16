From: "Aehmlo" <Aehmlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pysam supported platforms excludes macOS
Date: Fri, 16 Sep 2022 15:37:18 +0000
Message-ID: <191512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191512
X-GitHub-Login: Aehmlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Apologies if this is the wrong place/format for this issue; I'm a Nix newcomer.)

I'm trying to use the Python package [`pysam`](https://pysam.readthedocs.io/) on macOS. The package itself lists macOS as a supported platform, and the package seems to work just fine for me on macOS (using `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-shell --impure -p python39Packages.pysam`), but the `pkgs.python39Packages.pysam` derivation [lists only Linux](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/python-modules/pysam/default.nix#L112) as supported. I'd be happy to contribute a patch to change this if someone could help me figure out what needs to happen.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191512
