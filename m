From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskell.compiler.*: Preserve versions
Date: Mon, 18 Jan 2021 19:36:43 +0000
Message-ID: <109815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109815
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This PR illustrates the refactoring I had in mind for https://github.com/NixOS/nixpkgs/issues/109256.
I'd like to know whether it aligns with @peti expectations.
I'm writing this in my limited free time hoping that it helps someone. Feel free to take this commit and complete it, because it's unlikely that I will return to it.

 - [ ] generate aliases for ghc major versions https://github.com/NixOS/nixpkgs/issues/109256
 - [x] improve compiler attribute naming scheme (not necessary for #109256). `fullAttrs` can be removed if we don't actually want to move to a new naming scheme.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/109815
base-commit: cf00d4653f7fc3108ee996e7e30739ad3a5eda86
