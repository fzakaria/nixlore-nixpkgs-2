From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] electron_26: 26.2.4 -> 26.3.0
Date: Sun, 01 Oct 2023 21:37:40 +0000
Message-ID: <258483.patch.80e1c49cff40@nixpkgs.nixlore.dev>
In-Reply-To: <258483@nixpkgs.nixlore.dev>
References: <258483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258483/commits/80e1c49cff404fb317c0c457bdbfbead8bdadc36
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/info.json | 26 +++++++++++------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 328a03aaa401..cdf07f5c54cc 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -895,16 +895,16 @@
         "deps": {
             "src/electron": {
                 "fetcher": "fetchFromGitHub",
-                "hash": "sha256-i3S0sIbt8wLRXDo4R3M3epsVD7VUsYWqzdNeG/gRzXE=",
+                "hash": "sha256-deYr/VWVnnkLmotT5aqMomz7GzJlhKdkuxZhzj8guT0=",
                 "owner": "electron",
                 "repo": "electron",
-                "rev": "v26.2.4"
+                "rev": "v26.3.0"
             },
             "src": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-iIul2qfkAEx0JYYhjxTEIVGxSAlIeNJ3pFGfJqx0jMw=",
+                "hash": "sha256-yctASyLtsBAxK7S34wVJB64QKnQkV3jGXshKWVpMjVo=",
                 "url": "https://chromium.googlesource.com/chromium/src.git",
-                "rev": "116.0.5845.190",
+                "rev": "116.0.5845.228",
                 "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/third_party/hunspell/tests; rm -r $out/content/test/data; rm -r $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; "
             },
             "src/third_party/clang-format/script": {
@@ -1377,9 +1377,9 @@
             },
             "src/third_party/libvpx/source/libvpx": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-nBNbZSpuoOTNgddVhw9twbxtLTgjDypY5AtxQlzf1HE=",
+                "hash": "sha256-9zyYyamGsDO+a6ggdlxJ78xIGmaNyD7NcmQVIZW9oLA=",
                 "url": "https://chromium.googlesource.com/webm/libvpx.git",
-                "rev": "2245df50a6d360d33fccd51479c48f2210ed607a"
+                "rev": "278d0acd32c3fd544e6f99cbfd714df3430a6442"
             },
             "src/third_party/libwebm/source": {
                 "fetcher": "fetchFromGitiles",
@@ -1641,9 +1641,9 @@
             },
             "src/third_party/webrtc": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-1A5kogfs9QnEtfTbLuhDJZ30UyspHAZ4a5ULDIf021U=",
+                "hash": "sha256-MoEeE9iXW4bbwhugT40njlxPWO04LomykQk/hZb6TwQ=",
                 "url": "https://webrtc.googlesource.com/src.git",
-                "rev": "44bc8e96ed88005fec89a1cc479e291fea30d1b3"
+                "rev": "402f60c2eabefbc7a120ec01659690c7fdf89769"
             },
             "src/third_party/wuffs/src": {
                 "fetcher": "fetchFromGitiles",
@@ -1677,9 +1677,9 @@
             },
             "src/v8": {
                 "fetcher": "fetchFromGitiles",
-                "hash": "sha256-ZiUQKEuFP8RUJS/gIMiOsJOf+/mKvHbpdDe1l2NWCxM=",
+                "hash": "sha256-FniqsFWFZUclDsA+cOvX+FFxsnVd8lfMVCfrjiOn9fQ=",
                 "url": "https://chromium.googlesource.com/v8/v8.git",
-                "rev": "65d8fbecd82df64fe857a112d75ee7628a3d559c"
+                "rev": "47bf74e7ed48d3a0d6ea92f46c32be46ebed08fe"
             },
             "src/third_party/nan": {
                 "fetcher": "fetchFromGitHub",
@@ -1717,12 +1717,12 @@
                 "rev": "78d3966b3c331292ea29ec38661b25df0a245948"
             }
         },
-        "version": "26.2.4",
+        "version": "26.3.0",
         "modules": "116",
-        "chrome": "116.0.5845.190",
+        "chrome": "116.0.5845.228",
         "node": "18.16.1",
         "chromium": {
-            "version": "116.0.5845.190",
+            "version": "116.0.5845.228",
             "deps": {
                 "gn": {
                     "version": "2023-06-09",
