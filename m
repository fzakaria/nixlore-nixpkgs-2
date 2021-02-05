From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/i2c: add module to set up i2c permissions
Date: Fri, 05 Feb 2021 08:42:05 +0000
Message-ID: <111996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111996
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a very simple module that installs a single udev.
The rule set the ownership of all /dev/i2c-* devices to a
group, "i2c" by default but can be changed.

Fix issue #91771

###### Things done

- [x] Tested on NixOS via `hardware.i2c.enable = true`
- [x] Built NixOS manual
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111996
base-commit: cf8ad5efff2f4aff142bcce7de89ce3cf7dc0877
