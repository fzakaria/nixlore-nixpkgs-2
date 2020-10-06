From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] perlPackages.Hailo: init at 0.75
Date: Tue, 06 Oct 2020 08:19:22 +0000
Message-ID: <99707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99707
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds the `Hailo` Perl module

dependencies:

perlPackages.FileCountLines: init at 0.0.3
perlPackages.DirSelf: init at 0.11
perlPackages.TermSk: init at 0.18
perlPackages.ExpectSimple: init at 0.04
perlPackages.PodAbstract: init at 0.20
perlPackages.PodSection: init at 0.02
perlPackages.TestScriptRun: init at 0.08
perlPackages.TestExpect: init at 0.34
perlPackages.BotTraining: init at 0.07
perlPackages.BotTrainingMegaHAL: init at 0.03
perlPackages.BotTrainingStarCraft: init at 0.03

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99707
base-commit: 4eaf246f2441c9b7f86eceb966999c6d0821f7c5
