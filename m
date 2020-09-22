From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perldevel: 5.33.1 -> 5.33.2, perl-cross: 15ca535 -> f59d2b6
Date: Tue, 22 Sep 2020 09:24:43 +0000
Message-ID: <98454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98454
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `perldevel` to `5.33.2`

https://metacpan.org/release/XSAWYERX/perl-5.33.2/
https://metacpan.org/pod/release/XSAWYERX/perl-5.33.2/pod/perldelta.pod

dependencies:
perl-cross: https://github.com/arsv/perl-cross/commit/15ca5359f99698ef0a199bc307b7956c08907abc -> https://github.com/arsv/perl-cross/commit/f59d2b6a179760230d925550db78b93c410433e4

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98454
base-commit: 9f4962392aaddffde0c5c7fd4a941a676c89a514
