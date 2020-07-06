From: "marenz2569" <marenz2569@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firestarter: v1.7.4 fix commit hash
Date: Mon, 06 Jul 2020 13:51:55 +0000
Message-ID: <92456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92456
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Firestarter has been added to Nixpkgs before it was a public release. The tag v1.7.4 got involuntary into a commit. The actual release was a few months later.

###### Things done
I have changed the commit hash to the right one.
Fixes #91866

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC @astro

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92456
base-commit: 8ff97e82b40079e53041493452dfc3f6994466d8
