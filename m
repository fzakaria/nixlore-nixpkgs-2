From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build micromamba for all darwin platforms, too
Date: Wed, 22 Jun 2022 08:59:59 +0000
Message-ID: <178549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178549
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Micromamba is a cross-platform package manager popular in data science circles. The [nixpkgs version](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/tools/package-management/micromamba/) is currently only available for Linux, though. I tried locally and it builds and works just fine on `apple_aarch64` by changing `platform.linux` to `platform.all`. I am not sure if this is the best way to go about this. In any case, it would be very nice to have `micromamba` available for darwin, too!

**Metadata**

* Current nixpkgs: https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/tools/package-management/micromamba/
* homepage URL: https://github.com/mamba-org/mamba
* source URL: https://github.com/mamba-org/mamba
* license: bsd3
* platforms: unix, linux, darwin (?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178549
