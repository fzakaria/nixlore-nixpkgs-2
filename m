From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu-guest: remove security.rngd setting
Date: Wed, 06 Jan 2021 02:51:19 +0000
Message-ID: <108544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108544
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
Since release 20.09 `rngd.enable` defaults to false, so this setting is redundant.

Also fix the `qemu-quest` section of the manual that incorrectly claimed that `rngd` was enabled.

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108544
base-commit: 4746e1717f082663813861046c2774f395402bda
