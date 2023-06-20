From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: fix services not stopping
Date: Tue, 20 Jun 2023 18:45:03 +0000
Message-ID: <238796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238796
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #237591

This fixes a rather severe systemd bug that can render NixOS unusable for some tasks.

It might take some time until this patch is backported to `systemd-stable`. See: https://github.com/systemd/systemd-stable/issues/302

cc @NixOS/systemd

###### Things done

- [x] Tested on `x86_64-linux`. [Test src](https://gist.github.com/erikarvstedt/79244b556255f7875c846254815256d7).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238796
base-commit: 8b9041779d570adb5de8b3fae57c0dfcdb1fd920
