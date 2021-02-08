From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocrmypdf: 11.3.3 -> 11.6.0
Date: Mon, 08 Feb 2021 15:53:57 +0000
Message-ID: <112411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112411
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Update to latest upstream release 11.6.0
- Update license (was relicensed from GPL3 to [MPL 2.0](https://ocrmypdf.readthedocs.io/en/latest/release_notes.html?highlight=release#v11-0-0) and MIT)

Change log: https://github.com/jbarlow83/OCRmyPDF/blob/master/docs/release_notes.rst#v1160

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112411
base-commit: 2adfe5c3755fb229a01a89fe6148f9cb810ec785
