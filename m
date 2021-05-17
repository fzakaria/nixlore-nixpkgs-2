From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Mon, 17 May 2021 18:32:44 +0000
Message-ID: <123393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream update makes us no longer require the patch. Also add a darwin build based on @midchildan's diff from https://github.com/NixOS/nixpkgs/pull/123091#issuecomment-841681592.

@midchildan ping; I don't have a darwin system, but noticed that hydra didn't build a darwin version, so I added it as a platform. Also mentioned you as a co-author for the commit. Is this in line with what you suggested in the comment?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- arc_unpacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123393
base-commit: c6812829db72c1f09f71f9a4b91291d1ddbe5065
