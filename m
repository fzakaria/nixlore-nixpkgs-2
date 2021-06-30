From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.fontmath: 0.7.0 -> 0.8.0
Date: Wed, 30 Jun 2021 10:26:00 +0000
Message-ID: <128763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128763
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tested on `x86_64-linux`:
```
/nix/store/bcgvapk6hyiiakjzfk5pcn9ggvjiwssd-liberation-fonts-2.1.0
/nix/store/k4wir8q8v5pnjcsxrqjbxviv1n5dimn9-liberation-fonts-1.07.5
/nix/store/vpxxkph3999n79n2wgm1r308cv22p4yl-noto-fonts-emoji-2020-09-16-unicode13.1
/nix/store/0jj8ipa3knks45qsw3difpf34am94dg2-scfbuild-1.0.3
/nix/store/c2i6a9aqxkcmbnwgfl5l75qbzyy552v7-twitter-color-emoji-13.0.2
/nix/store/w08sgvf77fhirc2vf9afdsn013y7a97n-rictydiminished-with-firacode-1.2.2
/nix/store/gwirzkqdwms39ga1rqk09fjjj8fi4lyr-liberation-sans-narrow-1.07.6
/nix/store/7m8yv390xzya1x487cz5aivn0pg8y5j4-visidata-2.4
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128763
base-commit: 6d5723178d062e0fae5bc56f1421946e09661e7f
