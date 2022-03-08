From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] river: copy wayland-session from contrib
Date: Tue, 08 Mar 2022 23:21:23 +0000
Message-ID: <163391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163391
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Copies contrib/sway.desktop to share/wayland-sessions/ and declares a providedSession for NixOS. This should allow starting river from eg lightdm by adding the river package to `services.xserver.displayManager.sessionPackages`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163391
base-commit: 5100549f4dce6b7373e7864b4664af35d187f64c
