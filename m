From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packaging request: signal-desktop for aarch64-linux
Date: Mon, 12 Sep 2022 08:33:57 +0000
Message-ID: <190896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190896
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

https://github.com/signalapp/Signal-Desktop

nixpkgs has this packaged, but as a x86_64 binary only: https://github.com/NixOS/nixpkgs/blob/276b680c8f9b5e36e2f489c4e746273f7e7f8fb5/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix

Signal doesn't publish aarch64 binaries, so we'd have to compile these ourselves.

Arch Linux has a package for building Signal x86_64 from source, https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=signal-desktop-beta , with reports that only a small patch is needed to make it build on aarch64: https://aur.archlinux.org/packages/signal-desktop-beta#comment-880073.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190896
