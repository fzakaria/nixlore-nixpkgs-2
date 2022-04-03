From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quake3e is out of date
Date: Sun, 03 Apr 2022 07:12:54 +0000
Message-ID: <167005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167005
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `nixpkgs.quake3e`
current version: 2020-04-04 (nixos-21.11 and master)
desired version: 2022-04-01-dev

https://github.com/ec-/Quake3e/releases lists the last release as 2021-10-14 and a `latest` tag changes, not necessarily implying stable/release.

###### Notify maintainers

maintainers: @pmiddend

###### Additionally

In addition to the out of date version in nixpkgs there are the following problems:
 1. As of https://github.com/ec-/Quake3e/commit/5f8ce6d8dc2c7f2e386a3140949a934773a8b00f (2020-12-26) this game failed to start graphically, falling back to a console mode/dedicated server mode?
 2. The executables are named `$out/lib/quake3e.x64` and `$out/lib/quake3e.ded.x64`. These need to be linked/wrapped in `$out/bin` and perhaps have the architecture suffix removed? (This might be the convention of Quake3e's build system, but perhaps the user doesn't care to be reminded of their system's architecture when they start a game.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167005
