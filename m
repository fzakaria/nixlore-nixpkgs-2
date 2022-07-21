From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] linux/hardened/patches/5.15: 5.15.50-hardened1 -> 5.15.51-hardened1
Date: Thu, 21 Jul 2022 16:28:25 +0000
Message-ID: <182354.patch.482dc99c581d@nixpkgs.nixlore.dev>
In-Reply-To: <182354@nixpkgs.nixlore.dev>
References: <182354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182354/commits/482dc99c581db132b8d5c34bdd2195a9670bfd9a
X-GitHub-Login: IzumiRaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 362d5a564f3c2b8cf93ea33381ab86a9126cb8fa)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 42fd2c123922..675b2005ff15 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -32,12 +32,12 @@
     "5.15": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.15.50-hardened1.patch",
-            "sha256": "0vridxhn9s21d3r877ndnm7zg5iyqpm9lm319ccw47fwyydwwh4y",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.50-hardened1/linux-hardened-5.15.50-hardened1.patch"
+            "name": "linux-hardened-5.15.51-hardened1.patch",
+            "sha256": "0rfj0ypag0wn0ja77c920ppbqbik07i9yfrlhjanrz66vdip0z1r",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.51-hardened1/linux-hardened-5.15.51-hardened1.patch"
         },
-        "sha256": "03yp3gz45059gkzqbijbg503rxx4wihjg4c3ikz10f526xym0kam",
-        "version": "5.15.50"
+        "sha256": "1229m4r4n61n5l8anp2pcqdhajkwmavhr1z00n8gvx3yn9w4ifhz",
+        "version": "5.15.51"
     },
     "5.18": {
         "patch": {
