From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] httping: pull upstream fix for ncurses-6.3
Date: Sun, 14 Nov 2021 14:59:12 +0000
Message-ID: <145944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145944
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    nc.c:238:17: error: format not a string literal and no format arguments [-Werror=format-security]
      238 |                 wprintw(w, what);
          |                 ^~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145944
base-commit: 8612c1c07ff54eb3ed024df06c29a1b114b894cb
