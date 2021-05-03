From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] init nimbo at 0.2.4
Date: Mon, 03 May 2021 22:39:10 +0000
Message-ID: <121633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nimbo is a dead-simple wrapper for the AWS CLI that allows you to run jobs on AWS with a single command. All you need is a tiny config file, and Nimbo handles all the instance, environment, data, and IAM management. It also provides many useful commands to make it easier than ever to work with AWS from your terminal.

Apologies about the duplicate pull request (#121061), finals had me at the end of my rope (and I totally messed up that rebase heh)

I've tried to implement the feedback given on the previous PR, but if I've missed anything, and I probably have, I'll try and fix it.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121633
base-commit: 90c2fb1f2fd0ef3f0e453bc8cd6b28866e079aa0
