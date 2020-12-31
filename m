From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] fix string escaping
Date: Thu, 31 Dec 2020 23:56:57 +0000
Message-ID: <108086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108086
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sequences like `"\."` and `"\@"` are wacky within single quoted strings, there must be either `"."` or `"\\."`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108086
base-commit: 1811a07daa942722392566c5855aa7b6c1b610b9
