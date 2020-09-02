From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dub: 1.14.0 -> 1.22.0
Date: Wed, 02 Sep 2020 19:42:41 +0000
Message-ID: <96969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96969
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



###### Motivation for this change

Update to latest upstream

###### Things done

stop relying on deprecated `build.sh` script

remove tests that rely on network access or local maven

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/9hyfma4siw4wkwhrpx30xgrla9p3laa5-dub-1.14.0	  692104968
/nix/store/r1v73npv5qr17wa8ws1dwvrdzhk3xpf2-dub-1.22.0	  692290624

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96969
base-commit: dff0034a8b4f5166af2e9ce6811238ab1b43365d
