From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] powertop: pull upstream fix for ncurses-6.3
Date: Thu, 18 Nov 2021 22:18:53 +0000
Message-ID: <146553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146553
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    lib.cpp:586:24: error: format not a string literal and no format arguments [Werror=format-security]
      586 |         mvprintw(1, 0, notify);
          |                        ^~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146553
base-commit: 308d2cf2b9a4b162d85875d39f10325afe6b4d41
