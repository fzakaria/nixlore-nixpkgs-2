From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mysql80: 8.0.17 -> 8.0.22
Date: Mon, 11 Jan 2021 08:09:33 +0000
Message-ID: <109006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109006
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is an updated variation of @alyssais's #93371 for upgrading mysql80:

* Rebase and resolve merge-conflict
* Update a little further (8.0.22)
* Update another problematic reference to `/usr/bin/libtool` that appears in more recent versions. (I believe this was the cause of the prior build failure on `darwin`. It now builds on my local `darwin` box.)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/109006
base-commit: 1109e2423d4b4ce34a860a13beb87ac88e76a40f
