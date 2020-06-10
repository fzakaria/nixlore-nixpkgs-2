From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [20.03] Backport of nixpart0 fixes against glibc >= 2.28
Date: Wed, 10 Jun 2020 14:59:35 +0000
Message-ID: <90064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90064
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of pull request #89948 by @pbogdan against NixOS 20.03:

> ##### Motivation for this change
>
> While AFAICT not used directly in nixpkgs the package is used for provisioning new servers in nixops' Hetzner module.
>
> This PR contains a collection of fixes for the package's dependencies to unblock its build. Closes #86403.
>
> This branch contains the same commits as in https://github.com/NixOS/nixpkgs/issues/86403#issuecomment-628891971 just rebased onto more recent master.
>
> If accepted I will make a backport PR to 20.03 as well as per the discussion on the linked issue.
>
> /cc @nh2 
> /cc @kolloch @mkg20001 who might still be interested as well
>
> ###### Things done
>
> - [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
> - Built on platform(s)
>    - [x] NixOS
>    - [ ] macOS
>    - [ ] other Linux distributions
> - [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> - [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
> - [ ] Tested execution of all binary files (usually in `./result/bin/`)
> - [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
> - [ ] Ensured that relevant documentation is up to date
> - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Cc: @NixOS/backports

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90064
base-commit: db31e48c5c8d99dcaf4e5883a96181f6ac4ad6f6
