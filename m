From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel-hardened: update patches
Date: Sun, 31 Oct 2021 21:12:01 +0000
Message-ID: <144041.patch.57d537727ee8@nixpkgs.nixlore.dev>
In-Reply-To: <144041@nixpkgs.nixlore.dev>
References: <144041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144041/commits/57d537727ee8274fde773feab3c090842d748618
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/hardened/patches.json        | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index c0f9882cc145..85fe42625613 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -2,51 +2,51 @@
     "4.14": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-4.14.252-hardened1.patch",
-            "sha256": "1isqlqg4diz0i3f77rigvb07fs2p1v9w2h5165l0rnkb6h26i1gn",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/4.14.252-hardened1/linux-hardened-4.14.252-hardened1.patch"
+            "name": "linux-hardened-4.14.253-hardened1.patch",
+            "sha256": "1i01qfg49y2x7ib9cypbjpqv3m7mjn6nrp6w4bj9kqmjw59kfcqg",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/4.14.253-hardened1/linux-hardened-4.14.253-hardened1.patch"
         },
-        "sha256": "022rw51s8fzz6wcxa9xq6h60fglfx0hq7bmqgs5dlrci6plv4fwk",
-        "version": "4.14.252"
+        "sha256": "1mgl55c8fa2ry4qp0phkdkzjhwfnkbhvi266n348kyjyqnjl234f",
+        "version": "4.14.253"
     },
     "4.19": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-4.19.213-hardened1.patch",
-            "sha256": "03lk4m6sm3545s0xxx0w4sqgrsvrxqm8qg7swn05s36jj20viprm",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/4.19.213-hardened1/linux-hardened-4.19.213-hardened1.patch"
+            "name": "linux-hardened-4.19.214-hardened1.patch",
+            "sha256": "06dh220955haxfq5an08phydrsg0kv95wn0c6w4m0pn5bvx5vd5x",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/4.19.214-hardened1/linux-hardened-4.19.214-hardened1.patch"
         },
-        "sha256": "162f5y3jplql3ca5xy889mq6izjinryx2kx16zp582yvsqf8rwiq",
-        "version": "4.19.213"
+        "sha256": "0i08np4gxiks7chp6j328pdqb02apbba53mj4zvxb9v37qpxzqgz",
+        "version": "4.19.214"
     },
     "5.10": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.10.75-hardened1.patch",
-            "sha256": "17gm50aislxihfnmr4vi0p0gpg13m2pbldjpi81clnx93a7rrfw2",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.75-hardened1/linux-hardened-5.10.75-hardened1.patch"
+            "name": "linux-hardened-5.10.76-hardened1.patch",
+            "sha256": "10ygf0xbd3w50b90y8rsdjl8g1qk6qfb15cjgs5j008rardqx6ng",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.76-hardened1/linux-hardened-5.10.76-hardened1.patch"
         },
-        "sha256": "0jrhhk89587caw54nhnwms93kq33qdm75x5f18cp61xrxxgjyaqa",
-        "version": "5.10.75"
+        "sha256": "140qkvs88b5zh6mxxzpf36z1r8bbvyh3yigripqjz1k236x0j2j8",
+        "version": "5.10.76"
     },
     "5.14": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.14.14-hardened1.patch",
-            "sha256": "1hx5yal8jqnxr9c9ikvc6d0xp99kqjarj67720v9d4wvlmgsfabj",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.14.14-hardened1/linux-hardened-5.14.14-hardened1.patch"
+            "name": "linux-hardened-5.14.15-hardened1.patch",
+            "sha256": "0i2rsswf8fdhvh6zxhr8vclnm4p7qp2g22xns6pk7xrivz5w4krb",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.14.15-hardened1/linux-hardened-5.14.15-hardened1.patch"
         },
-        "sha256": "0snh17ah49wmfmazy6x42rhvl484h657y0iq4l09a885sjb4xzsd",
-        "version": "5.14.14"
+        "sha256": "01m4qw1z7xn3ngsbm1bvcvikqpkjjr9n8585556wkmz9d469mwvl",
+        "version": "5.14.15"
     },
     "5.4": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.4.155-hardened1.patch",
-            "sha256": "0l8h9i6asiypgbxl90370kzfsyyc3f4vwl2r191arvrsgw863bid",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.155-hardened1/linux-hardened-5.4.155-hardened1.patch"
+            "name": "linux-hardened-5.4.156-hardened1.patch",
+            "sha256": "02w2zzf65iiswj2qkg8jy8jpgrabfyrllqvhcrayr30ikj70szq6",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.156-hardened1/linux-hardened-5.4.156-hardened1.patch"
         },
-        "sha256": "0f2hfz76rnhmv99zhbh7n1z48316ilxrxrnh4b5m3lj84y80y36c",
-        "version": "5.4.155"
+        "sha256": "1zkpqfhrc5n0yiij3jzvzywgabva53c8668f1ly1pkrzcbj77zh6",
+        "version": "5.4.156"
     }
 }
