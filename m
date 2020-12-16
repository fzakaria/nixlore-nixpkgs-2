From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minecraft: Update script URL
Date: Wed, 16 Dec 2020 17:59:05 +0000
Message-ID: <107046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107046
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I just accidentally downgraded Minecraft because we depended on Arch's AUR and they were not up-to-date yet.
This change points the version logic at the source of truth for the Minecraft launcher.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Pinging people who have previously updated Minecraft:
@hyperfekt @cpages @TredwellGit

References:
https://github.com/flathub/com.mojang.Minecraft/issues/36
https://bugs.mojang.com/secure/attachment/224554/launcher_log.txt <-- This shows us that the URL has been used since at least June 2019

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107046
base-commit: 84bc4d25fed2ddb561812bdba912011f7825360e
