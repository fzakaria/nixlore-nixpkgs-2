From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-watch: from 7.6.1 to 7.8.0 + fix builds
Date: Tue, 27 Apr 2021 23:40:45 +0000
Message-ID: <120953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120953
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/passcod/cargo-watch/issues/170 for more context

- Update `cargo-watch` to 7.8.0
- Include `libiconv` as buildInput on Darwin

###### Motivation for this change

`cargo-watch` no longer builds on Darwin.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120953
base-commit: e08752c4d48434d17edbaa74a6b11d10bcb1e16b
