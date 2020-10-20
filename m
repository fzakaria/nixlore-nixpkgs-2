From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghostscript: 9.52 -> 9.53.3 and jbig2dec: 0.18 -> 0.19
Date: Tue, 20 Oct 2020 21:21:10 +0000
Message-ID: <101215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101215
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/ArtifexSoftware/jbig2dec/blob/0.19/CHANGES

https://www.ghostscript.com/doc/9.53.3/News.htm

https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-713118125

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101215
base-commit: 507a5e95dae135d22740a1282e5e6096e3e71ed7
