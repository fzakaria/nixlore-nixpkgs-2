From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/hardened/patches/5.17: 5.17.11-hardened1 -> 5.17.14-hardened1
Date: Fri, 27 May 2022 11:04:53 +0000
Message-ID: <174907.patch.84aa4a6bf269@nixpkgs.nixlore.dev>
In-Reply-To: <174907@nixpkgs.nixlore.dev>
References: <174907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174907/commits/84aa4a6bf269b08480f375dea0edeaa3ebfff7d1
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index b6485a32851c..a92831b170d2 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -42,12 +42,12 @@
     "5.17": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.17.11-hardened1.patch",
-            "sha256": "01l4k1j23ckkifjxwaq9lcfp7ynpasyn5f7nqsff6xx2wcg0qyxf",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.17.11-hardened1/linux-hardened-5.17.11-hardened1.patch"
+            "name": "linux-hardened-5.17.14-hardened1.patch",
+            "sha256": "sha256-GDIqlZfzWDIU/cVE/YLTEMX4p53BTemcs72O9yzC7QQ=",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.17.14-hardened1/linux-hardened-5.17.14-hardened1.patch"
         },
-        "sha256": "0c8vz02lbfm0zkgsr1gvdp8bzxz255dk863pnakw6d77z9bfc22p",
-        "version": "5.17.11"
+        "sha256": "sha256-C+RjcXNeSkpIzLuPTgOD/X/mDk/x5JqEZYLw39+aWmQ=",
+        "version": "5.17.14"
     },
     "5.4": {
         "patch": {
