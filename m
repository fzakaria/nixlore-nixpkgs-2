From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/stdenv: Minor syntax fix.
Date: Wed, 26 Jul 2023 19:19:51 +0000
Message-ID: <245583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245583
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Escaping `<` and `>` with backslashes is not necessary inside ``` `` ```, and in fact it makes them appear literally, [as can be seen here](https://nixos.org/manual/nixpkgs/stable/#fun-wrapProgram).  Also, the first backslash isn't even placed right.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245583
base-commit: 96f7ceb7b980489b79e9cc084bdb4b9481d421a6
