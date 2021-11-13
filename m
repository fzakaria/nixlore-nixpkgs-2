From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lifelines: pull pending upstream inclusion fix for ncurses-6.3
Date: Sat, 13 Nov 2021 20:50:56 +0000
Message-ID: <145789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145789
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    screen.c:430:17: error: format not a string literal and no format arguments [-Werror=format-security]
      430 |                 wprintw(win, _(qSdbrdonly));
          |                 ^~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145789
base-commit: 95382df163ab7418e0941f7f1422a36cdda13791
