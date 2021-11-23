From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bviplus: pull pending upstream inclusion fix for ncurses-6.3
Date: Tue, 23 Nov 2021 22:32:41 +0000
Message-ID: <147196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    creadline.c:71:3: error: format not a string literal and no format arguments [-Werror=format-security]
       71 |   mvwprintw(w, y, x, prompt);
          |   ^~~~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147196
base-commit: 9a94d3722537cff6b33e3350a2398ac20f9b6c9c
