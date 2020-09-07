From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protege: init at 5.5.0
Date: Mon, 07 Sep 2020 15:08:58 +0000
Message-ID: <97365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds [Protege](https://protege.stanford.edu/), a free, open-source ontology editor and framework for building intelligent systems.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  Not applicable here, not a nixos module
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  It's a new application, no packages do or will depend upon it
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  Tested also using runtime-sandboxing (`nix-shell -I nixpkgs=. --pure -p protege`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  Couldn't run the command due to error, but it's around 60MB large
  `error: Please be informed that this pseudo-package is not the only part of
Nixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs
without some special measures to handle failing packages, like those taken
by Hydra.`
- [ ] Ensured that relevant documentation is up to date
  No documentation needed here
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
  Yes, except for the maintainers field. Happy to take a look and update it from time to time, but can't fully commit as maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97365
base-commit: e7ab6c321919236d5beb51370785d094f6c49a2a
