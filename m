From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt-5/modules/qtbase.nix: omit --host and --build configureFlags
Date: Thu, 09 Mar 2023 09:49:55 +0000
Message-ID: <220315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

QT's configure script doesn't understand these, so let's not pass them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220315
base-commit: 3432d092bc947cd8c2cfbf83a875b37aef126f66
