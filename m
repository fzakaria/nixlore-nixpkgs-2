From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixos: added navidrome service
Date: Tue, 23 Jun 2020 15:50:49 +0000
Message-ID: <91366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change
I recently added the navidrome support with #88928, now should be nice to have the corresponding module service.

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).


I was inspired by the `airsonic` and the `transmission` modules, I tested it and it works great.
However since this is my first NixOS module I'm sure that something needs to be improved, even for for this reasons the commits name aren't nice.
When someone will say that's fine I'll do `git rebase` to squash the commits into a single one with the correct message.

@rnhmjoj Since you have merged the `navidrome` package, maybe you are the most suitable for a review here. Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91366
base-commit: 7c162b09393c61386437b505162644a9a98c0cce
