From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] linux/hardened/patches/5.10: 5.10.31-hardened1 -> 5.10.32-hardened1
Date: Wed, 28 Apr 2021 13:38:55 +0000
Message-ID: <121026.patch.c25237273b82@nixpkgs.nixlore.dev>
In-Reply-To: <121026@nixpkgs.nixlore.dev>
References: <121026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121026/commits/c25237273b82f2864f7ab3cd18df69d013b6c13c
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4611413ec683ead12d69fdee772db38b41476cc7)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 484cc404ee0f..2bd27dec7212 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -13,9 +13,9 @@
     },
     "5.10": {
         "extra": "-hardened1",
-        "name": "linux-hardened-5.10.31-hardened1.patch",
-        "sha256": "1cwxicwxasi8immv3k24m7l5i9iv7k70dbgfq9gl29rmjzgbkmxn",
-        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.31-hardened1/linux-hardened-5.10.31-hardened1.patch"
+        "name": "linux-hardened-5.10.32-hardened1.patch",
+        "sha256": "0vl01f6kpb38qv9855x1c4fzih1xmfb1xby70dzfkp5bg53ms5r3",
+        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.32-hardened1/linux-hardened-5.10.32-hardened1.patch"
     },
     "5.11": {
         "extra": "-hardened1",
