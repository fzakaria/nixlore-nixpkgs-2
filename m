From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uncertainties: 3.1.2 -> 3.1.4
Date: Tue, 14 Jul 2020 18:49:42 +0000
Message-ID: <93137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93137
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump and enable tests.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via `nix-shell --pure -I nixpkgs=$PWD -p 'python3.withPackages (p: [ p.uncertainties])' --run 'python3 -c "import uncertainties as u; print(u.ufloat(1.2, 0.1)**2)"'``
- [x] Tested compilation of all pkgs that depend on this
- [x] Tested execution of all binary files (none)
- [x] Determined the impact on package closure size (identical)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93137
base-commit: e99389a94238c5c9086e6bf357a8969ca5ac48f5
