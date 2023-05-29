From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] codeium: 1.2.40 -> 1.2.44
Date: Mon, 29 May 2023 14:51:47 +0000
Message-ID: <234808.patch.5e20e7dea2c6@nixpkgs.nixlore.dev>
In-Reply-To: <234808@nixpkgs.nixlore.dev>
References: <234808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234808/commits/5e20e7dea2c678f5c700455d730121199b4c6228
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 22 +++++++++----------
 pkgs/development/tools/codeium/default.nix    |  4 ++--
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 3b75b7c26409..bf954043b7b0 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -422,14 +422,14 @@
         "webstorm"
       ],
       "builds": {
-        "223.8836.1185": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
-        "231.9011.31": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
-        "231.9011.34": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
-        "231.9011.35": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
-        "231.9011.38": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
-        "231.9011.39": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
-        "231.9011.41": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip",
-        "231.9161.38": "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip"
+        "223.8836.1185": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip",
+        "231.9225.18": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip",
+        "231.9225.23": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip",
+        "232.8660.111": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip",
+        "232.8660.143": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip",
+        "232.8660.185": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip",
+        "232.8660.186": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip",
+        "232.8660.197": "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip"
       },
       "name": "codeium-ai-autocomplete-for-python-js-ts-java-go-and-more"
     }
@@ -452,6 +452,7 @@
     "https://plugins.jetbrains.com/files/164/369533/IdeaVim-2.4.1-signed.zip": "sha256-dI+Oh6Z+OuqiS8yJI/PbelZdg2YCmoGw9NGotvKc0no=",
     "https://plugins.jetbrains.com/files/17718/369180/github-copilot-intellij-1.2.16.2847.zip": "sha256-qsKmVhgh8FyZN4cWbt/UKQEnk+3ANR2U2+wo5sVZZf8=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
+    "https://plugins.jetbrains.com/files/20540/353364/codeium-1.2.44.zip": "sha256-KVtSsfRONaIMpxKBTy2un4ix2aOU/xvXr+25UonChjU=",
     "https://plugins.jetbrains.com/files/631/368891/python-232.8660.185.zip": "sha256-SqHA6I+mJeBH/Gjos+OiTayClesl5YBLqHvXIVL5o9k=",
     "https://plugins.jetbrains.com/files/6981/363869/ini-231.9225.21.zip": "sha256-/HljUhlum/bmgw0sfhK+33AgxCJsT32uU/UjQIzIbKs=",
     "https://plugins.jetbrains.com/files/6981/367671/ini-232.8660.158.zip": "sha256-ZJuLy0WM1OC6pjeEyBFDeOqbUz0gcUIgd71k4ggcCeA=",
@@ -465,8 +466,7 @@
     "https://plugins.jetbrains.com/files/8182/367350/intellij-rust-0.4.199.5414-231.zip": "sha256-uHitLtuxa6w7XL0kdGf1hPAah8OpsrUWBLxbUNf7Y9o=",
     "https://plugins.jetbrains.com/files/8182/367438/intellij-rust-0.4.199.5415-232.zip": "sha256-qa7R+YfVWu/x5p8t28tDtRtMH6dZCGZzMXycpK+epQo=",
     "https://plugins.jetbrains.com/files/8554/365482/featuresTrainer-232.8660.129.zip": "sha256-SCxqar6a7Q6sOFuZWNXtLRiSd7/34ydhWpL8groKT0U=",
-    "https://plugins.jetbrains.com/files/8607/318851/NixIDEA-0.4.0.9.zip": "sha256-byShwSfnAG8kXhoNu7CfOwvy4Viav784NT0UmzKY6hQ=",
-    "https://plugins.jetbrains.com/files/9568/366117/go-plugin-232.8660.142.zip": "sha256-MPeTPoSUvfjwdWifKxlYHmmVNr+nOD22Hp4srRQbG/o=",
-    "https://plugins.jetbrains.com/files/20540/351195/codeium-1.2.40.zip": "sha256-B5WuaZJWoXhQk4CBRFOGt6yF7C6beLhvcGkMwLAoZL4="
+    "https://plugins.jetbrains.com/files/8607/370632/NixIDEA-0.4.0.10.zip": "sha256-pq9gFDjNmgZAXe11f6SNdN6g0xu18h/06J5L2lxUwgk=",
+    "https://plugins.jetbrains.com/files/9568/366117/go-plugin-232.8660.142.zip": "sha256-MPeTPoSUvfjwdWifKxlYHmmVNr+nOD22Hp4srRQbG/o="
   }
 }
diff --git a/pkgs/development/tools/codeium/default.nix b/pkgs/development/tools/codeium/default.nix
index afd9241f0bac..8844c3c957cb 100644
--- a/pkgs/development/tools/codeium/default.nix
+++ b/pkgs/development/tools/codeium/default.nix
@@ -4,14 +4,14 @@ let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
   pname = "codeium";
-  version = "1.2.40";
+  version = "1.2.44";
   bin = "$out/bin/codeium_language_server";
   name = "${pname}-${version}.gz";
   srcs = {
     x86_64-linux =  fetchurl {
       inherit name;
       url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${version}/language_server_linux_x64.gz";
-      hash = "sha256-86IK46teZDksP6ko1E24uf2EH7rwYJV110udGUGf7Bg=";
+      hash = "sha256-YptZzj+ZtMLk5d3/wDcEyKnV+DfhOeh/CeR+rGv0+Hg=";
     };
     aarch64-linux =  fetchurl {
       inherit name;
