From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libdwarf CVE-2022-32200
Date: Fri, 10 Jun 2022 22:50:16 +0000
Message-ID: <177227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177227
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following security vulnerability in libdwarf has been published.

> libdwarf 0.4.0 has a heap-based buffer over-read in _dwarf_check_string_valid in dwarf_util.c.

https://nvd.nist.gov/vuln/detail/CVE-2022-32200

We have two vulnerable versions:
- 20210528
-  0.4.0

The patch we need to apply is:
- https://github.com/davea42/libdwarf-code/commit/8151575a6ace77d005ca5bb5d71c1bfdba3f7069

Maintainer:
 - @Atry 

Please reference the CVE id with `Fixes: CVE-2022-32200` in the commit message.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177227
