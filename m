From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/54] systemd: fix services not exiting
Date: Tue, 20 Jun 2023 09:39:48 +0000
Message-ID: <238734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238734
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #237591

This fixes a rather severe systemd bug that can render NixOS 23.05 unusable for some tasks.

It might take some time until this patch is backported to `systemd-stable`. See: https://github.com/systemd/systemd-stable/issues/302

cc @NixOS/systemd

###### Things done

- [x] Tested on `x86_64-linux`. [Test src](https://gist.github.com/erikarvstedt/79244b556255f7875c846254815256d7).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238734
base-commit: c4434c7ac529d3e69617766daaaca101fe8cecc0
