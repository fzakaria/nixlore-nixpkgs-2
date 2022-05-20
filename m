From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfreeaptx: avoid rebuilding on Linux for now
Date: Fri, 20 May 2022 14:30:21 +0000
Message-ID: <173775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173775
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 152765ca8b caused thousands of rebuilds;
let's save doing that work on nixpkgs master.

###### Things done

The usual checklist doesn't apply.  This commit returns hashes on non-darwin to the state before PR #173689.  It's a bit counter-intuitive that empty strings do not get filtered but `null` values do...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173775
base-commit: 7ee64873f3d58ec84bedf25a1b05a6c8e0907fe3
