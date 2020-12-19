From: "Preisschild" <Preisschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stern: use stern/stern as upstream source
Date: Sat, 19 Dec 2020 16:01:07 +0000
Message-ID: <107202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107202
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes #107015

[wrecker/stern](https://github.com/wercker/stern) hasn't received any commits since 2019.
The maintainer of stern doesn't work at wercker anymore, and it seems noone else there is maintaining it (https://github.com/wercker/stern/issues/140).

The community has since moved to [stern/stern](https://github.com/stern/stern) with improvements to the original source.

###### Things done
Since the stern/stern repo has moved to Gomod, I had to refactor this package a bit.
I also added myself as a maintainer, so i can help keeping the package up2date

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107202
base-commit: 6dc6c33a06d86ad0998dda9168202488b2643ec9
