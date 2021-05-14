From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bkyml: init at 1.4.3
Date: Fri, 14 May 2021 07:15:36 +0000
Message-ID: <122958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR closes https://github.com/NixOS/nixpkgs/issues/122953 by adding the [`bkyml`](https://pypi.org/project/bkyml/) python application to `pkgs/tools/misc/bkyml`. `bkyml` is a CLI tool to generate a pipeline in yaml format to be consumed by a [Buildkite](https://buildkite.com) agent on the fly.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122958
base-commit: 636b3581f6d1ec5bd75054ef803a74c8a3ab0226
