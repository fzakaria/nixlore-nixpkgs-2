From: "victorluft" <victorluft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] charles: 4.2.8 -> 4.6.1
Date: Mon, 29 Mar 2021 13:48:12 +0000
Message-ID: <117939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117939
X-GitHub-Login: victorluft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[upstream changelog
](https://www.charlesproxy.com/documentation/version-history/)

Note that as of 4.5, charles 4 now requires jdk11, and also has a different download path. I've updated that such that charles 3 will still build. (I did also test jdk11 with charles 3 to see if that was functional, but it doesn't appear to be)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117939
base-commit: 21c89facbcf06a2f1469bdcf6b654edefe697c7b
