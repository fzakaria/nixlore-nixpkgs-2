From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texinfo: texinfoInteractive t/malformed-split.sh hangs
Date: Thu, 07 Jan 2021 14:24:07 +0000
Message-ID: <108675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108675
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When (re)building texinfoInteractive, all tests up until `t/split.sh` pass, but `t/malformed-split.sh` hangs.

**To Reproduce**
Steps to reproduce the behavior:

`nix-build '<nixpkgs>' -A texinfoInteractive --check` (in my case on nixos-unstable, 1a57d96edd156958b12782e8c8b6a374142a7248 and d9dba88d08a9cdf483c3d45f0d7220cf97a4ce64)

**Additional context**

Interesting comment at https://www.mail-archive.com/cygwin-patches@cygwin.com/msg08053.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108675
