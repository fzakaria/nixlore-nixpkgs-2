From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Fri, 26 Feb 2021 21:01:08 +0000
Message-ID: <114507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Vimiv is an image viewer with Vim-like keybindings. A Qt version has long been developed and is meant to superseed the old and now outdated GTK version (which is already in Nixpkgs). This pull request adds the newer Qt based `vimiv-qt`.

Please review carefully! This is my first contribution to Nixpkgs.

In particular, I have the following questions:
- At the moment updates have to be done manually. I am not monitoring the development of `vimiv-qt`. How will I know when the package is outdated? I know that there are automated ways using bots. What is the preferrable way to get notified about updates as a maintainer?
- I manually added the commands of the [make file](https://github.com/karlch/vimiv-qt/blob/master/misc/Makefile) into `postInstall`. Please let me know if this is OK! 

Thank you!

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114507
base-commit: ccabc238a8bd142e58c2cd8db8ebd78ab38555d9
