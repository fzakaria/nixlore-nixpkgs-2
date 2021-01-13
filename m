From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vorbis-tools: 1.4.0 -> 1.4.2
Date: Wed, 13 Jan 2021 00:57:11 +0000
Message-ID: <109242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109242
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Closes #56371

The [upstream issue](https://gitlab.xiph.org/xiph/vorbis-tools/issues/2324) @vcunat created, calling for a new release after a literal decade, was closed and [this commit](https://gitlab.xiph.org/xiph/vorbis-tools/-/commit/4ba87d43d177d66bac8bd1fc75dbd64d352b0e71) says 1.4.1 is now released.

Some of the debian patches stopped applying, but I'm not sure if all of them can be dropped. Debian hasn't updated (and [accroding to repology](https://repology.org/project/vorbis-tools/versions) nobody else either), so we can't just follow what they're doing, right now.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109242
base-commit: 71e471636a0ff9d5467341867f7c25da22fcc726
