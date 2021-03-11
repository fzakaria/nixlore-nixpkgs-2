From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mat2: init at 0.12.0
Date: Thu, 11 Mar 2021 23:40:08 +0000
Message-ID: <116005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixes https://github.com/NixOS/nixpkgs/issues/115991
closes https://github.com/NixOS/nixpkgs/pull/112413

closes https://github.com/NixOS/nixpkgs/pull/112413

Differences to https://github.com/NixOS/nixpkgs/pull/112413:
* Python module since e.g. https://0xacab.org/jvoisin/mat2-web uses it
* bubblewrap support
* executable paths are patched in
* path to `mime.types` is patched in (can be removed once https://github.com/NixOS/nixpkgs/pull/113908 is done)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

@nbraud Would you like to be added to `meta.maintainers`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116005
base-commit: e1ae077b4b5b3e8479221d107cde771568fe951b
