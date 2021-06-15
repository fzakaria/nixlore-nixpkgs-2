From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/testing: mark test attr sets for recursion by tools
Date: Tue, 15 Jun 2021 15:02:29 +0000
Message-ID: <126957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126957
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to teach ofborg to happily evaluate
`@ofborg test installer` as _all_ tests under the installer node

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126957
base-commit: fbf1aa9a335b3797d3dcda42688387114379a206
