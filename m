From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jnettop: pull pending upstream inclusion fix for ncurses-6.3
Date: Sun, 14 Nov 2021 09:34:51 +0000
Message-ID: <145885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145885
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    jcursesdisplay.c:111:17: error: format not a string literal and no format arguments [-Werror=format-security]
      111 |                 mvprintw(2, 0, statusMessage);
          |                 ^~~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145885
base-commit: 80c83e8944e64442fdb4ea9d0320e28b157e4bad
