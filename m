From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixUnstable: pre20211001 -> pre20211006
Date: Wed, 06 Oct 2021 20:45:19 +0000
Message-ID: <140807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140807
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specific reason to update is to pull in logging fix:
  c6718a9d950214 "Don't reset the logger in a vfork"

Otherwise 'nix build' does not report build progress correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140807
base-commit: 1d88d6faedf9255f2fcb30b1e9b1065f4524ddf4
