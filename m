From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [21.05] yt-dlp: init at 2021.10.10
Date: Sun, 17 Oct 2021 09:02:10 +0000
Message-ID: <141956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141956
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry picked from master:
- e40ceba3fc172b6610eb0da96384636e08a510e2
- 7b3170056d6e9f36a860b7ae11416b5ee5529ae3
- 288b36f84cb7b81af0541e6e5706460978ad70a5
- 0a7137a2dfe05ba080381fb8e4f311b43c534a01
- 225637dd596c14f63a5b9ebf54accd6e44997df1
- 560ce8d15c760b16b52606a678bc861d3a8908bc
- bac5fde048203c8cd5f1f5445f38757383223f4d
- 99b632b2208b69911f3ca48cc0f5fb095e2d2314
- 58269d4875b357fba7a34608bbe5691eecf30fb4

###### Motivation for this change

This would be useful to have on the stable distribution since `youtube-dl` is currently unusable.

###### Things done

- Tested the `yt-dlp` binary.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141956
base-commit: 88b914e7e432fe3059740866f10303fed5397a5f
