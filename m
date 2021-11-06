From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smemstat: pull pending upstream inclusion fix for ncurses-6.3
Date: Sat, 06 Nov 2021 21:15:45 +0000
Message-ID: <144929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144929
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    smemstat.c:348:33: error: format not a string literal and no format arguments [-Werror=format-security]
      348 |         (void)mvprintw(cury, 0, buf);
          |                                 ^~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144929
base-commit: 7016c7df1cbbb322f0bbe1a6ca326c74d55d2a1e
