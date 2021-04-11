From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Revert "nixos/home-assistant: use override before overridePythonAttrs"
Date: Sun, 11 Apr 2021 22:01:24 +0000
Message-ID: <119191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119191
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#118719

This breaks patching the package, overriding is a mess.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119191
base-commit: 62ce5aa19ad18897e5eefcf57fb7d74842c8dcfc
