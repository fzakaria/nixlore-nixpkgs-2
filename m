From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: win-spice out of date, (qxlwddm: 0.11 -> 0.21) (usbdk: 1.0.4 -> 1.0.22) (vdagent: 0.7.3 -> 0.10.0)
Date: Wed, 28 Jul 2021 10:21:58 +0000
Message-ID: <131796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131796
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: win-spice

current version: 0.11
desired version: 0.21

Note that this is a collection of components with separate version numbers, the package version is taken only from one of them. The following updates also should be made:

qxlwddm: 0.11 -> 0.21
usbdk: 1.0.4 -> 1.0.22
vdagent: 0.7.3 -> 0.10.0

###### Notify maintainers

maintainers: @fortuneteller2k

###### Note for maintainers

Hi Fortune, the original maintainer---Thomas Strobel---appears to be unavailable on GH, so I just tagged you since you fixed the 7z issue recently. I'll submit a PR for this myself though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131796
