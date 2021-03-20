From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ell: 0.36 -> 0.38, iwd: 1.11 -> 1.12
Date: Sat, 20 Mar 2021 14:05:18 +0000
Message-ID: <117029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117029
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ell, https://git.kernel.org/pub/scm/libs/ell/ell.git/tree/ChangeLog?h=0.38
> ver 0.38:
> 	Fix issue with DHCP v6 Rapid Commit option check.
> 	Fix issue with handling RFC8018/RFC1423 padding.
>
> ver 0.37:
> 	Fix issue with D-Bus filter messages with no interfaces set.
> 	Add support for PKCS#12 certification loading.

iwd, https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/ChangeLog?h=1.12

> ver 1.12:
> 	Fix issue with handling retry roaming without higher RSSI.
> 	Fix issue with WPA3, OWE and FILS authentication handling.
> 	Fix issue with handling locally generated deauth frames.
> 	Fix issue with quick scanning and connect interaction.
> 	Add support for diagnostic D-Bus interfaces.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117029
base-commit: a171e5d0a79dd2a35470d9a94d014a927bb8b137
