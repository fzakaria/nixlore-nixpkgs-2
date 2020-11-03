From: "moinessim" <moinessim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] MSBuild: Move to backup file to change LICENSE to lowercase.
Date: Tue, 03 Nov 2020 04:18:06 +0000
Message-ID: <102579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102579
X-GitHub-Login: moinessim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I got this error while installing fsharp41, which depends on msbuild.

> mv: 'LICENSE' and 'license' are the same file
> builder for '/nix/store/kyqil2bm40m4ngz8shjyz64156wl6yfg-msbuild-16.3+xamarinxplat.2019.07.26.14.57.drv' failed with exit code 1

Tried to use `use-case-hack = true` in nix.conf with no success (I'm using nix-darwin).
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102579
base-commit: 428701ba392d7edf97b40a08516bd4663f8b2f80
