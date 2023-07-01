From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zdns: 2022-03-14-unstable -> 2023-04-09-unstable
Date: Sat, 01 Jul 2023 09:24:32 +0000
Message-ID: <240879.patch.c94163aa2333@nixpkgs.nixlore.dev>
In-Reply-To: <240879@nixpkgs.nixlore.dev>
References: <240879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240879/commits/c94163aa233314d6f38c76ffba13f3b953681d10
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/zdns/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/zdns/default.nix b/pkgs/tools/security/zdns/default.nix
index 354dd5b64475..9b0c33f2802e 100644
--- a/pkgs/tools/security/zdns/default.nix
+++ b/pkgs/tools/security/zdns/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "zdns";
-  version = "2022-03-14-unstable";
+  version = "2023-04-09-unstable";
 
   src = fetchFromGitHub {
     owner = "zmap";
     repo = pname;
-    rev = "d659a361f6d5165462c10e1c1243f420175e066b";
-    hash = "sha256-856O6H03me3IM39/+6n56KJIetL+v4on6+lJx5D2Pcw=";
+    rev = "ac6c7f30a7f5e11f87779f5275adeed117227cd6";
+    hash = "sha256-que2uzIH8GybU6Ekumg/MjgBHSmFCF+T7PWye+25kaY=";
   };
 
-  vendorSha256 = "sha256-5kZ0voyicnqK/0yrMYW+gR1vVDyptW6I1HgyG4zleX8=";
+  vendorHash = "sha256-daMPk1TKrUXXqCb4WVkrUIJsBL7uzXLJnxWNbHQ/Im4=";
 
   meta = with lib; {
     description = "CLI DNS lookup tool";
