From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] f2fs-tools: 1.13.0 -> 1.14.0 [20.09]
Date: Thu, 12 Nov 2020 02:05:59 +0000
Message-ID: <103527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103527
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow use of 'compression' option on volume creation, supported at
mount-time in kernels 5.6+

(cherry picked from commit b467630062f6dac3cebc205b8e1b42566ba218cb)

###### Motivation for this change

Addresses 5 CVEs: Issue roundup: #101150
```Report for f2fs-tools
     nixos-20.09: f2fs-tools-1.13.0 (1.13.0): pkgs/tools/filesystems/f2fs-tools/default.nix:20
       Issues: 101150 (Containing 5 CVE(s)) Hash:NwPunTqpedk5yfSaIEOgMg==
nixpkgs-unstable: f2fs-tools-1.14.0 (1.14.0): pkgs/tools/filesystems/f2fs-tools/default.nix:20
       Issues: 
  CVE Block
  NwPunTqpedk5yfSaIEOgMg== => CVE-2020-6104,CVE-2020-6105,CVE-2020-6106
                              CVE-2020-6107,CVE-2020-6108
```
Review of changelog doesn't show any differences in existing usage.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103527
base-commit: d3634f458894a19de90e8000fa8ae67dbf16f568
