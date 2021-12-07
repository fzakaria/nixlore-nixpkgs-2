From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fontconfig broken in NixOS 21.11
Date: Tue, 07 Dec 2021 21:52:45 +0000
Message-ID: <149462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149462
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version `2.13.94`, fontconfig fails to detect all variations/weights for some fonts.
I've noticed this because fonts failed to render correctly after upgrading to NixOS 21.11.

I've filed an [upstream bug report](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/303), which contains a Nix-based [repro script](https://gist.github.com/erikarvstedt/10eb1a55f1eab6ae0fa77df290b51334).

We should revert to version `2.13.93` until this is fixed.

cc @jtojnar @andresilva

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149462
