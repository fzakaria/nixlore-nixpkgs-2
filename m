From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perldevel: 5.33.3 -> 5.33.4, perl-cross: 65e06e2 -> 6c11560
Date: Sun, 22 Nov 2020 14:26:29 +0000
Message-ID: <104607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104607
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://metacpan.org/changes/release/TOMHUKINS/perl-5.33.4

dependencies:
perl-cross: https://github.com/arsv/perl-cross/commit/65e06e238ccb949e8399bdebc6d7fd798c34127b -> https://github.com/arsv/perl-cross/commit/6c115604fcbf01ceb3c6d7c13206a7590abf6c21

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested OK on `linux x64` and `darwin x64`

Result of `nixpkgs-review pr 104607` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- perldevel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104607
base-commit: f015d212e81d7553781430473e4e6a3e209ddf66
