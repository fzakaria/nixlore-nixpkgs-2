From: "dougch" <dougch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] s2n: 0.10.23->1.0.0, rename package to s2n-tls
Date: Wed, 03 Mar 2021 17:22:07 +0000
Message-ID: <115004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115004
X-GitHub-Login: dougch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to GitHub org AWS from AWSlabs


###### Motivation for this change

s2n has been renamed to s2n-tls and moved from GitHub org AWSLabs to AWS.  Additionally, we've released v1.0.0, to signify this is no longer experimental. Sim-links are in place on GitHub to prevent breakage to out of date urls or artifact downloads. 

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115004
base-commit: f456b461ea8ea2cd5e9be382ea769a1c19086177
