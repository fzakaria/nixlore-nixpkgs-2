From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gfs2-utils: pull pending upstream inclusion fix for ncurses-6.3
Date: Sun, 07 Nov 2021 09:15:30 +0000
Message-ID: <144972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144972
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

        hexedit.c:227:9: error: format not a string literal and no format arguments [-Werror=format-security]
          227 |         printw(s2);
              |         ^~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144972
base-commit: 031c605049318d8903a9c692b90bef3e35dc2ad6
