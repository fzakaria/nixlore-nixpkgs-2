From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add imagemagick-support to exwm's emacs
Date: Tue, 04 Aug 2020 09:51:18 +0000
Message-ID: <94648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94648
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is an open [discussion](https://github.com/NixOS/nixpkgs/issues/70631) about how to add ImageMagick-support to emacs. Unfortunately, there is no solution to add ImageMagick-support to emacs when using EXWM. This PR is an intent to fix this.

I added pkgs.imagemagick to the cfg.extraPackages attribute in my config (though I'm not sure if it's really necessary).

This is just a proposal, and I see that, for now, the code is not very flexible. I'm happy for suggestions on how to make adding packages to exwm's emacs more flexible, in case it's necessary.

Closes #70631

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
GitHub: https://github.com/NixOS/nixpkgs/pull/94648
base-commit: 04f9cd0b0c118367a0c0ac54301402c7b9985732
