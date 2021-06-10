From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vivaldi: 3.8.2259.37-1 -> 4.0.2312.24-1
Date: Thu, 10 Jun 2021 14:35:17 +0000
Message-ID: <126489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126489
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Vivaldi major version upgrade: 3 -> 4: https://vivaldi.com/blog/vivaldi-4-0/

###### Things done

Tested with `proprietaryCodecs=true; enableWidevine=true;`.
Verified https://help.vivaldi.com/desktop/media/html5-proprietary-media-on-linux/ and https://html5test.com/

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126489
base-commit: 3912cf9371ea8d9141e6c09a37939a3f6fdcb028
