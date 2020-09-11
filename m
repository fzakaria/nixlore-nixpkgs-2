From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netatop: 2.0 -> 3.1
Date: Fri, 11 Sep 2020 15:14:10 +0000
Message-ID: <97779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97779
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Build failures (#97479)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

None of these previously built:
```
λ nix-build -A linuxPackages_5_4.netatop -A linuxPackages_4_4.netatop -A linuxPackages_latest.netatop
/nix/store/5v3l5p4jd8vcanzqz279ajjgz143q5rs-netatop-5.4.64-3.1
/nix/store/g1zgzmajimsl8gl5ai7wysirsb92jf2z-netatop-4.4.235-3.1
/nix/store/55mlcqxazwfl5lhxhad52h8blx6c4j9g-netatop-5.8.8-3.1
```
**! Needs cherry-pick into 20.09!**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97779
base-commit: 5e0112b7ef581053fcd15a44aa9f104b8df186e2
