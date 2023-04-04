From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "bind: remove hard-coded `allow-query` config setting"
Date: Tue, 04 Apr 2023 21:35:27 +0000
Message-ID: <224712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224712
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#221108

This broke the config of my own DNS and a friend's

The servers started responding with `recursion requested but not available` when authoritative zones were queried from outside the cachenetworks.

This is a _HUGE_ footgun

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224712
base-commit: 246567a3ad88e3119c2001e2fe78be233474cde0
