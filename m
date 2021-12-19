From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does the sdImage builder compress the ext4 image regardless of `sdImage.compressImage`?
Date: Sun, 19 Dec 2021 19:47:52 +0000
Message-ID: <151359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151359
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is particular wasteful when using binfmt emulation to build images for `aarch64`. I'd much prefer if the `build.sdImage` derivations args would allow me to opt out of any unnecessary compression.

https://github.com/NixOS/nixpkgs/blob/ae969de2bbf871583109d10f812d854ae8d4a878/nixos/modules/installer/sd-card/sd-image.nix#L21

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151359
