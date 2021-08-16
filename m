From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gdm: remove udev-settle dependency
Date: Mon, 16 Aug 2021 09:44:43 +0000
Message-ID: <134302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134302
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See https://github.com/NixOS/nixpkgs/issues/73095

It looks like it can finally be removed: the `Failed to open gpu '/dev/dri/card0'` error is gone and the `nixosTests.gnome` test is passing (checked 4 times in a row).

###### Things done

- [x] Tested via `nixosTests.gnome`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134302
base-commit: e55554491df6e7b789d7f3d6a3b354df3575e1c6
