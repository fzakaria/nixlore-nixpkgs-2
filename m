From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [20.09] mopidy-local: init at 3.1.1
Date: Tue, 20 Oct 2020 18:02:39 +0000
Message-ID: <101197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101197
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@mweinelt [mentioned](https://github.com/NixOS/nixpkgs/pull/93400#issuecomment-711363435):

> As the `mopidy-local-{sqlite,images}` packages are broken on 20.09 I think this is worth backporting to `release-20.09`.

This is a backport of https://github.com/NixOS/nixpkgs/pull/93400.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I also tested compiling a `buildEnv` with `mopidy-local` and `mopidy-iris` and running the resulting `mopidy` binary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101197
base-commit: 7b32c9dd0c391c68adb0a874834cfddb76e22df0
