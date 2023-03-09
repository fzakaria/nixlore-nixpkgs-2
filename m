From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5/qtbase.nix: add mysqlSupport
Date: Thu, 09 Mar 2023 09:46:29 +0000
Message-ID: <220312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220312
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit switches `libmysqlclient`-enablement from `!=null`-style to `fooSupport`-style, by adding an additional boolean parameter `mysqlSupport`.

This parameter defaults to `stdenv.hostPlatform==stdenv.buildPlatform`, so there should be no change in behavior for the non-cross-compiling case.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220312
base-commit: 3e09d895a9a54ef65aaf9d74567177d7777713f6
