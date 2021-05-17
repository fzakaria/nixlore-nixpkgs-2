From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beam-packages: drop erlang R18 R19 R20
Date: Mon, 17 May 2021 08:44:47 +0000
Message-ID: <123333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123333
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These versions are not supported by upstream anymore

I have not dropped R21 because R24 is still a bit of a pain in some situations

Yaws needed R18, if this breaks yaws, i think we may have to drop it. @cillianderoiste is the maintainer, maybe he want to chim in.

Also i did not put anything int he release notes.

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123333
base-commit: 4f51b501fe6c6bd19fdefae272a42f16820f3cdd
