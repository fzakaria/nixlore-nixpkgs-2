From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: add passthru.tests
Date: Tue, 05 Jan 2021 03:25:24 +0000
Message-ID: <108449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108449
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add passthru.tests so that postgresql gets tested more.

cc @thoughtpolice @danbst @globin @marsam @pacien @lovesegfault for respectively maintainership of the `postgresql` package, of the `postgresql-wal-receiver` nixos test, and for having noticed the initial issue.

Hopefully ofborg will know which packages to test-build because I'm not sure I got them all, even though the change should only affect passthru and thus not even trigger a rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108449
base-commit: a7331d1403e7480b2a68700977cef290491ababc
