From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide a way to include sd-image-aarch64.nix / iso-image.nix without profiles
Date: Thu, 31 Dec 2020 14:17:59 +0000
Message-ID: <108049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108049
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently sd-image-aarch64.nix imports profiles/base.nix and profiles/installation-device.nix. This is good for building an sd card image used for an initial installation, but I would like to be able to import sd-card-aarch64.nix in my final config and build the config.system.build.sdImage attribute. This is already possible, but it also includes profiles/base.nix and profiles/installation-device.nix, which don't want.

So currently I have to copy all the contents of sd-image-aarch64.nix to my host config to achieve this, which is just not nice.

CC @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108049
