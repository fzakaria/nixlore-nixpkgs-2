From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/paperless: add required syscall
Date: Thu, 22 Sep 2022 06:34:43 +0000
Message-ID: <192388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192388
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
`unpaper` requires syscall 238 (`set_mempolicy`).
Add this by un-blocking the systemd syscall filter set `@resources` which is safe in the context of paperless.

#### Things done
- [x] `nixosTests.paperless` succeeds on `x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192388
base-commit: 659e794cd5ca017f568e161b397ca07e3b01f7ca
