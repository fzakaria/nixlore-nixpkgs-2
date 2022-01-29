From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libf2c: explicitly disable parallel builds
Date: Sat, 29 Jan 2022 12:38:16 +0000
Message-ID: <157279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157279
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to enable build parallelism exposes missing dependency:

    libf2c> main.c:4:10: fatal error: signal1.h: No such file or directory
    libf2c>     4 | #include "signal1.h"
    libf2c>       |          ^~~~~~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157279
base-commit: 40e67807878c5a9c0bf199d626c2837656a50def
