From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kramdown-rfc2629: 1.3.37 -> 1.4.1 and move to rubyPackages
Date: Mon, 22 Mar 2021 21:22:48 +0000
Message-ID: <117283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117283
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates the package to the latest version. Now the version of `kramdown` required by it matches to the one in `ruby-packages.nix`, so we no longer need to separate it from `ruby-packages.nix`.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- kramdown-rfc2629 (rubyPackages.kramdown-rfc2629)
- rubyPackages.certified
- rubyPackages.json_pure
- rubyPackages_2_7.certified
- rubyPackages_2_7.json_pure
- rubyPackages_2_7.kramdown-rfc2629
- rubyPackages_3_0.certified
- rubyPackages_3_0.json_pure
- rubyPackages_3_0.kramdown-rfc2629

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117283
base-commit: 7289645071256c0026644dcdf0df759340b0bd77
