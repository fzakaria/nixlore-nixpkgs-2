From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove Pillow 6
Date: Sun, 05 Sep 2021 21:55:09 +0000
Message-ID: <136817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136817
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It has many known vulnerabilities and the 6 branch seem not to be supported.

https://github.com/python-pillow/Pillow/milestones
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pillow/6.nix

Causing issues like https://github.com/NixOS/nixpkgs/issues/124590.

Reference: https://github.com/NixOS/nixpkgs/pull/125352

We should remove it when all packages that need it are updated.

cc maintainers @goibhniu @prikhi @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136817
