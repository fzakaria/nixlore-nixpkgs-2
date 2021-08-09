From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zeroad: 0.0.24b -> 0.0.25
Date: Mon, 09 Aug 2021 11:58:47 +0000
Message-ID: <133251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133251
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[New alpha release of 0 A.D.](https://play0ad.com/new-release-0-a-d-alpha-25-yauna/)

I’ve run the game and it seems to work fine, but the `ActorEditor` binary gives me an error `Failed to load image from file "ICON_ActorEditor".` I’m not sure if this was working for Alpha 24 though, and their [development wiki](https://trac.wildfiregames.com/wiki/Actor_Editor) says that editor is broken on Linux anyway.

I also observed that the archives I downloaded yesterday had a different hash from today. In both cases, the md5sums matched the ones on the release page, so I assume they made some last-minute changes. Hopefully it won’t change further, otherwise the build would break again.

The `wxGTK` update is probably not necessary but since 3.1 is available and appears to work fine I thought it’s better to update the dependency.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133251
base-commit: 2995a644bfa2a6825a11ad49c2ed0e8b8c654252
