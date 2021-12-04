From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlPackages.pg_auto_failover: upstream fix for ncurses-6.3
Date: Sat, 04 Dec 2021 18:36:06 +0000
Message-ID: <148621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148621
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as:

    watch.c:673:2: error: format not a string literal and no format arguments [-Werror=format-security]
      673 |  mvprintw(r, context->cols - strlen(help), help);
          |  ^~~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148621
base-commit: e0c74a4d1fcdfd5d439322e95bdcf3b0a7b3812a
