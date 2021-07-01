From: "heisenberg33" <heisenberg33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix default pager environment
Date: Thu, 01 Jul 2021 20:04:29 +0000
Message-ID: <128916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128916
X-GitHub-Login: heisenberg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Causes `dmesg -H` (aka `dmesg --human`) to actually work.

see https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-680702220

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128916
base-commit: 5a46be366ee953d6bc9687cce10c3d42b4adbee4
