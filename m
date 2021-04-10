From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to test wayland programs
Date: Sat, 10 Apr 2021 11:33:05 +0000
Message-ID: <119016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119016
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
While writing the test for plasma wayland, I've noticed the only test wayland session manager is the GNOME 3 one, and it does it by calling the JS internal API https://github.com/NixOS/nixpkgs/blob/c32ba28e67f809caa83a0f836bcc3d0bfcee98d1/nixos/tests/gnome3.nix#L47

**Expected behavior**
A set of python API, similar to the X11 ones, that can test wayland applications.


**Notify maintainers**
@peterhoeg please add this to the wayland project
@NixOS/nix-core

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119016
