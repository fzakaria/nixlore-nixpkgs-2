From: "shdpl" <shdpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [nixos/lightdm] allow for background option to be either path or color
Date: Fri, 17 Sep 2021 23:04:30 +0000
Message-ID: <138336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138336
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested for background set to ```#000000``` for *enso-os*, *gtk* and *mini* greeters which seem to be only ones using that option. 

###### Motivation for this change
Ability to use color as an addition to the background as the default for the greeter.

###### Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138336
base-commit: 4f5137569b39e844a9e816ef6be0dd4804c0bc81
