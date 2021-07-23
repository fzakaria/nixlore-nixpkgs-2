From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: fix functionArgs for functors
Date: Fri, 23 Jul 2021 19:11:37 +0000
Message-ID: <131267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131267
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`functionArgs` should give valid results on
functions that have been identified with `lib.isFunction`
instead of erroring out.

this probably requires considerable backporting?

/cc @Infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131267
base-commit: a79a5b880c29602426ccc77ab131639f34a32d47
