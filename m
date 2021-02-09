From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_xpdf:_4.02_=E2=86=92_4.03?=
Date: Tue, 09 Feb 2021 21:45:02 +0000
Message-ID: <112587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112587
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Changelog:
```sh
$ cat ANNOUNCE | sed -n '13,24p'
4.03 is primarily a bug fix release.  There are some new features:

* XpdfReader improvements:
  - Implemented selection extension via shift-click, and word/line
    selection via double/triple click.
  - Added default bindings for ctrl-mousewheel-up/down to zoom in/out.
  - Added a help menu item that shows all of the key bindings.

* Various new command line options for pdftotext, pdftohtml, pdftoppm,
  pdftopng, and xpdf.

See the `CHANGES' file for a complete list of changes.
```
* replace download links from `xpdfreader-dl.s3.amazonaws.com` and `ftp.foolabs.com` to `dl.xpdfreader.com`
* fix wrapping on darwin
* fix licenses
* update libxpdf

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112587
base-commit: ed6ccd4b27cdc05e12909843b3d46d6c3bfe02e0
