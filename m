From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ell, iwd: update
Date: Thu, 21 Jan 2021 04:53:47 +0000
Message-ID: <110275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110275
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- ell: 0.35 -> 0.36
- iwd: 1.10 -> 1.11

> ver 0.36:
>	Fix issue with strict netlink attribute validation.
>	Fix issue with DUID generation for DHCPv6.
>	Add support for Address Conflict Detection.
>	Add support for PKCS#12 algorithms handling.
>	Add support for PKCS#12 key derivation algorithm.
>	Add support for RC2 and ARC4 cipher suites.

https://git.kernel.org/pub/scm/libs/ell/ell.git/tree/ChangeLog?h=0.36

> ver 1.11:
>	Add support for ACD client for static configuration.
>	Add support for intelligent scan of all frequencies.

https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/ChangeLog?h=1.11

###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/110275
base-commit: 123ce74548c50a20a5deb525c3bf2fe9c5385ab4
