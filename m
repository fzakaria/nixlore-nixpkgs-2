From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-jlink: 7.66 -> 7.88m
Date: Fri, 21 Jul 2023 09:21:45 +0000
Message-ID: <244637.patch.a94d1be35f3b@nixpkgs.nixlore.dev>
In-Reply-To: <244637@nixpkgs.nixlore.dev>
References: <244637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244637/commits/a94d1be35f3bb4c70cec9cb8254dc08dfb6bba54
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/segger-jlink/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
index 15ddbbc88098..d4ed9a4a64f2 100755
--- a/pkgs/development/tools/misc/segger-jlink/default.nix
+++ b/pkgs/development/tools/misc/segger-jlink/default.nix
@@ -12,25 +12,25 @@ let
   supported = {
     x86_64-linux = {
       name = "x86_64";
-      sha256 = "90aa7e4f5eae6e60fd41978111b3ff124ba0269562d0d0ec3110d3cb4bb51fe2";
+      sha256 = "sha256-WwUF/DZ+vECG30quvotMQFverTtj+pfQh2sEZl2mkPQ=";
     };
     i686-linux = {
       name = "i386";
-      sha256 = "18aea42cd17591cada78af7cba0f94a9d851e9d29995b6c8e1e7033d0af35d1c";
+      sha256 = "sha256-rLVWaHg2IJJdWF7O3xObJEeOqWW6CNhCF8TJrq04Zy8=";
     };
     aarch64-linux = {
       name = "arm64";
-      sha256 = "db410c1df80748827b4e25ff3abceee29e28305a0a7e30e4e39bb5c7e32f1aa2";
+      sha256 = "sha256-/63qLIEnJkCaeevj/uC5qN3LLpt0QqrlduvxjKYEW58=";
     };
     armv7l-linux = {
       name = "arm";
-      sha256 = "abcdaf44aeb2ad4e769709ec4fe971e259b23d297a98f58199c7bdf26db82e84";
+      sha256 = "sha256-6GaNC5jIMZGX7UmqRMbSSXQypc/a36gD0Yxf/N8ATyM=";
     };
   };
 
   platform = supported.${stdenv.system} or (throw "unsupported platform ${stdenv.system}");
 
-  version = "766";
+  version = "788m";
 
   url = "https://www.segger.com/downloads/jlink/JLink_Linux_V${version}_${platform.name}.tgz";
 
