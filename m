From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calibre-web: don't use the flask_login alias
Date: Fri, 21 Oct 2022 06:01:07 +0000
Message-ID: <197024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197024
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was somehow forgotten in a11a2a6d18 (PR #196488).

https://hydra.nixos.org/build/195985112
- - -
The usual checklist doesn't apply here.  I checked:
- [x] `git grep flask_login`
- [x] `nix build -f pkgs/top-level/release.nix tarball`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197024
base-commit: 0b8181e2640ddb98ac1c4e76cd5e8e68dde4dd79
