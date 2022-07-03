From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Realmd missing from SSSD
Date: Sun, 03 Jul 2022 19:30:21 +0000
Message-ID: <180043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180043
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

To join a machine to an AD or LDAP domain, SSSD relies on the `realmd` package which is a userspace cli tool to perform the one time join operation (done imperatively).

This is currently missing and consequently makes joining a nixos machine to a domain non-trivial.

Realmd is a freedesktop project (I'm assuming with RedHat blessings)

Package metadata:
- URL: https://www.freedesktop.org/software/realmd/
- [Build Instructions](https://www.freedesktop.org/software/realmd/contribute.html)
- LICENSE: [LGPLv2.1](https://cgit.freedesktop.org/realmd/realmd/tree/COPYING)

Please let me know if any other information is needed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180043
