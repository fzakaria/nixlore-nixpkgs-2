From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.ncurses: mark as broken
Date: Sat, 04 Dec 2021 20:00:11 +0000
Message-ID: <148629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as:

    dist/build/UI/NCurses/Enums.chs.h:140: (column 25) [ERROR]  >>> Unknown identifier!
      Cannot find a definition for `KEY_EVENT' in the header file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148629
base-commit: ba4fa46ea1204a31fa57a23503182af799ec70ca
