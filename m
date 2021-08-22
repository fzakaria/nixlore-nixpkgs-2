From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Sun, 22 Aug 2021 14:05:06 +0000
Message-ID: <135284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/H-M-H/Weylus

###### Motivation for this change
Adds the weylus package and module, which allows you to use your tablet as an input device for your computer; Similar to Wacom drawing boards.

It's not a binary source package due to the build process being very complex, having to compile ffmpeg and headers for graphics from source separately. I tried packaging it source based but it ended up looking something like this, and even this failed to build: https://github.com/legendofmiracles/nixpkgs/commit/3689ae97319418fd56aba0f16677f5fcf27ae27b

The GUI starts on both xorg (my display server) and wayland (tested by changing the sway nixos test a bit)

How should I add the program to the release notes? All current release notes are only services.*.
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ? ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135284
base-commit: 28d0c3a1501c9b26610c9649d6176a4d7744ba7b
