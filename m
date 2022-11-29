From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux/hardened/patches/6.0: 6.0.9-hardened1 -> 6.0.10-hardened1
Date: Tue, 29 Nov 2022 22:18:14 +0000
Message-ID: <203677.patch.3c5d9e23257f@nixpkgs.nixlore.dev>
In-Reply-To: <203677@nixpkgs.nixlore.dev>
References: <203677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203677/commits/3c5d9e23257f6657e8ef225e76857f12655c0259
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 1b04670deac7..9fbdb35f0323 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -52,11 +52,11 @@
     "6.0": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-6.0.9-hardened1.patch",
-            "sha256": "13bi9lbbcv3ydw837sbqs313dxlwpnrp9zy6mz18gqx30pbzzjfs",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.0.9-hardened1/linux-hardened-6.0.9-hardened1.patch"
+            "name": "linux-hardened-6.0.10-hardened1.patch",
+            "sha256": "1zbhqwhbzjc2jsmbrqk6y4w62b9drhzh2kb1p5bwgi3nd17f43jj",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.0.10-hardened1/linux-hardened-6.0.10-hardened1.patch"
         },
-        "sha256": "1irip1yk62carcisxlacwcxsiqib4qswx6h5mfhv8f97x04a4531",
-        "version": "6.0.9"
+        "sha256": "1l0xak4w7c16cg8lhracy8r18zzdl0x5s654w6ivyw6dhk6pzr9r",
+        "version": "6.0.10"
     }
 }
