From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] linux/hardened/patches/5.15: 5.15.74-hardened1 -> 5.15.75-hardened1
Date: Thu, 27 Oct 2022 12:38:25 +0000
Message-ID: <198063.patch.fa182fed5937@nixpkgs.nixlore.dev>
In-Reply-To: <198063@nixpkgs.nixlore.dev>
References: <198063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198063/commits/fa182fed59371b85dafdb18a2d34e6e450b3b201
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6dce5b8937ec4f018fa91f66d30bcf6a5893bde9)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index c937c7210e5e..aa1550c82e3e 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -32,12 +32,12 @@
     "5.15": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.15.74-hardened1.patch",
-            "sha256": "0ygfz210zz0k5fza2530vwayjz3r32973lbhfsyyc0fq6vghqhn2",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.74-hardened1/linux-hardened-5.15.74-hardened1.patch"
+            "name": "linux-hardened-5.15.75-hardened1.patch",
+            "sha256": "1qyk468v9bvx5jv3h610l1xy86klradb3ayxxmhw57xgh6964gbc",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.75-hardened1/linux-hardened-5.15.75-hardened1.patch"
         },
-        "sha256": "0ra2ijpw7w07gm3kjwyszlwfq2rbnmq84z50qhv5r0svz2i3j59c",
-        "version": "5.15.74"
+        "sha256": "1ijzqkp9mbfvm8ii5rash401b6wqywkql9j2rxdgbk2r6vfmp9nr",
+        "version": "5.15.75"
     },
     "5.19": {
         "patch": {
