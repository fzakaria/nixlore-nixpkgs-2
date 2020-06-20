From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: manual: add missing steps to NIXOS_LUSTRATE instructions
Date: Sat, 20 Jun 2020 11:55:50 +0000
Message-ID: <91164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91164
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Crucial steps missing from the manual. See #49520.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

My knowledge of this area is very superficial, but I have verified that without the steps outlined in #49520 the lustration process fails (leading to an unbootable system dropping into grub rescue), and that with these steps lustration succeeds.

I have therefore added the aforementioned steps to the manual.

I would welcome help from someone more knowledgeable in this area to:

+ Add commentary to the steps
+ Check whether a more optimal sequence of steps can be found.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91164
base-commit: 3eea039a964ecefbc657498b3829dfa19727f069
