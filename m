From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/jellyseerr: init"
Date: Thu, 16 Feb 2023 16:58:30 +0000
Message-ID: <216664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216664
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#216100. it depends on another PR that wasn't merged yet. let's not leave a module around that doesn't eval, and put it back when #216037 makes it in.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216664
base-commit: 36a944b21676b0e412637a48f3c232ab2373d705
