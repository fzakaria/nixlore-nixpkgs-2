From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] host: pull pending upstream inclusion fix for ncurses-6.3
Date: Sun, 14 Nov 2021 09:19:46 +0000
Message-ID: <145881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145881
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    display-main.c:59:9: error: format not a string literal and no format arguments [-Werror=format-security]
       59 |         wprintw(dump_win, str);
          |         ^~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145881
base-commit: 80c83e8944e64442fdb4ea9d0320e28b157e4bad
