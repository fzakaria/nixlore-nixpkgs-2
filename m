From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [20.03] syncthing: 1.3.4 -> 1.6.1
Date: Tue, 14 Jul 2020 13:58:32 +0000
Message-ID: <93123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93123
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
syncthing is very old, fix issue #92271.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox))
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via `nixosTest.syncthing-init nixosTests.syncthing-relay`
- [x] Tested compilation of all pkgs that depend on this change
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
7 packages updated:
qsyncthingtray syncthing (1.3.4 → 1.6.1) syncthing-cli (1.3.4 → 1.6.1) syncthing-discovery (1.3.4 → 1.6.1) syncthing-gtk syncthing-gtk syncthing-relay (1.3.4 → 1.6.1)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/rnhmjoj/.cache/nixpkgs-review/pr-93123-1/build.nix
[6 built, 54 copied (169.9 MiB), 33.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/93123
6 packages built:
python27Packages.syncthing-gtk qsyncthingtray syncthing syncthing-cli syncthing-discovery syncthing-relay
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93123
base-commit: 1a92d0abfcdbafc5c6e2fdc24abf2cc5e011ad5a
