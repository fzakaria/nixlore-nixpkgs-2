From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] irqbalance: pull pending upstream inclusion fix for ncurses-6.3
Date: Tue, 09 Nov 2021 22:31:01 +0000
Message-ID: <145268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145268
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix build on ncurses-6.3 fails as:

    ui/ui.c:714:16: error: format not a string literal and no format arguments [-Werror=format-security]
      714 |         printw(copy_to);
          |                ^~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145268
base-commit: 36d4aed2aaf9489f6b28518a138f084d55fee2a5
