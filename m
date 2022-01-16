From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `flex` package should provide `lex` binary
Date: Sun, 16 Jan 2022 01:18:31 +0000
Message-ID: <155168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155168
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On most linux distributions, `/bin/lex` is provided by the `flex` package as a symlink to `/bin/flex`. This is not the case on NixOS, which makes building some software that expects a `lex` binary difficult.

NixOS should change the `flex` package to provide `/bin/lex` in addition to the `/bin/flex` and `/bin/flex++` that it currently provides.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155168
