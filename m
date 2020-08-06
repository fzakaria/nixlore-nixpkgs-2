From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cproto, ocamlPackages.gmetadom, yasr: use patch file extension
Date: Thu, 06 Aug 2020 01:19:25 +0000
Message-ID: <94762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94762
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using the `.patch` file extension means these files are ignored by editorconfig.
```
pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations:
	7: Trailing whitespace
	12: Trailing whitespace
	18: Trailing whitespace
	23: Trailing whitespace
pkgs/applications/audio/yasr/20_maxpathlen:
	9: Trailing whitespace
pkgs/applications/audio/yasr/40_dectalk_extended_chars:
	7: Trailing whitespace
pkgs/development/tools/misc/cproto/cproto_patch:
	9: Trailing whitespace
pkgs/development/ocaml-modules/gmetadom/gcc-4.3.dpatch:
	13: Trailing whitespace
	16: Trailing whitespace
	18: Trailing whitespace
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94762
base-commit: 8d57f75f7a1d04ecbf30333c104c9124cfca9331
