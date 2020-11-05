From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.xorgserver: strange crash on Intel GPU
Date: Thu, 05 Nov 2020 16:20:40 +0000
Message-ID: <102942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102942
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have personally encountered https://gitlab.freedesktop.org/xorg/xserver/-/issues/1068

See also https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/508

**To Reproduce**
Steps to reproduce the behavior:
1. Have wrong hardware? I have Thinkpad W530 and apparently it is my  Intel(R) HD Graphics 4000 (IVB GT2) / 8086:0166:17aa:21f5 card that breaks things.
2. Have Xorg server 1.20.9
3 Launch Xorg
4. Observe segfault

**Expected behavior**

Xorg starts.

**Context**

Not exactly NixOS setup, but Nixpkgs Xorg; situation very similar to upstream description etc.

Currently running from the top of upstream branch server-1.20; works fine for me. Have not yet checked if the three patches from upstream Merge Request for revert are exactly the ones needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102942
