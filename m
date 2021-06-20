From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.certifi: does not support python2
Date: Sun, 20 Jun 2021 13:26:09 +0000
Message-ID: <127561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Support was officially dropped in https://github.com/certifi/python-certifi/commit/5efdd48f719d9c3c7c8f9a812da2256d088eab78.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Effect of this PR:
```
15 packages removed:
buttersink (†0.6.9) cloudmonkey (†5.3.3) datadog-agent (†6.11.2) euca2ools (†2.1.4) fast-export (†200213) fMBT (†0.42) graal (†19.2.1) jvmci (†19.3-b05) mercurial (†4.9.1) mx (†5.247.1) nixops (†1.7) opae (†1.0.0) python2.7-bitbucket-cli (†0.5.1) tsung (†1.7.0) zabbix-cli (†2.2.1)
```
@NixOS/nixops-committers Merge https://github.com/NixOS/nixpkgs/pull/127453 if you care about NixOps 1.7.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127561
base-commit: 34e5bf44fb04c6bb524e1af77c190cd810afb1cf
