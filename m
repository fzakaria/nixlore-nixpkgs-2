From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Mon, 21 Jun 2021 18:26:00 +0000
Message-ID: <127707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#127486

That has to be done using `packageOverrides`. And please avoid introducing `pythonPackages.sqlalchemy_1_3`.

See https://github.com/NixOS/nixpkgs/pull/126872 for how it should be done (for mautrix-signal in that case).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127707
base-commit: f69ba850a761549a396407cf9137838f2bfe90fa
