From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: do not --disable-bootstrap, create libgcc output, or create checksum output on Darwin
Date: Thu, 06 Apr 2023 04:43:42 +0000
Message-ID: <224944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224944
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [broke `gcc` on Darwin](https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1497918111).

This fixes it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224944
base-commit: be07e18261eb3ec2154ea35a3b72c045c6259949
