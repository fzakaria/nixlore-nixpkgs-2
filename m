From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] nixos/flakeAutoUpgrade: init
Date: Sun, 30 Apr 2023 09:11:36 +0000
Message-ID: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes


This is useful for updating and testing once nixos config periodically on a build server.
You can then use this server as a subsituter and just download the result and switch to that configuration 
I'm unsure about the name. Maybe someone has a better suggestion.


###### Things done/todo

- [x] allow force pushing to the update branch by using `git reset`
- [x] use submodules to define multible build services
- [x] allow specifing multible build attributes. Which are all build
- [ ] find a better name

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229085
base-commit: cddc1135626fdd9bbd0a76a39c086c48af8b8e6b
