From: "Demian Garcia" <sfyatee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plan9port: 2022-09-12 -> 2023-03-31
Date: Fri, 26 May 2023 03:55:43 +0000
Message-ID: <234133.patch.e82d13fa07c3@nixpkgs.nixlore.dev>
In-Reply-To: <234133@nixpkgs.nixlore.dev>
References: <234133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234133/commits/e82d13fa07c3e33810b99798dafd3f8d24a1bdea
X-GitHub-Login: sfyatee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/plan9port/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 2aab36372715..56e191232452 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "plan9port";
-  version = "2022-09-12";
+  version = "2023-03-31";
 
   src = fetchFromGitHub {
     owner = "9fans";
     repo = pname;
-    rev = "ffbdd1aa20c8a20a8e9dcd3cec644b6dfa3c6acb";
-    hash = "sha256-Lq5B4VYUetkHwhFX2EaLr33wR1aLIiVn8OBobxjFt7I=";
+    rev = "cc4571fec67407652b03d6603ada6580de2194dc";
+    hash = "sha256-PZWjf0DJCNs5mjxtXgK4/BcstaOqG2WBKRo+Bh/9U7w=";
   };
 
   postPatch = ''
