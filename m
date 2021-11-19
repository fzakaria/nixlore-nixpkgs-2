From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wiimms-iso-tools: pull pending upstream inclusion fix for ncurses-6.3
Date: Fri, 19 Nov 2021 09:41:14 +0000
Message-ID: <146600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146600
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    src/lib-std.c:3623:32: error: format not a string literal and no format arguments [-Werror=format-security]
     3623 |             ERROR0(ERR_WARNING,errmsg);
          |                                ^~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146600
base-commit: c5682bc163f2e65a98ab5d46af1e0879b376926f
