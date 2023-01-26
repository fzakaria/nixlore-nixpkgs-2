From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "libdatrie: depend on libiconv unconditionally"
Date: Thu, 26 Jan 2023 07:12:06 +0000
Message-ID: <212724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212724
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#212669

It caused too large rebuild; needs to go to `staging` instead (or change).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212724
base-commit: 8a0e5429e55ba745615a90509b3a8548d73e68fa
