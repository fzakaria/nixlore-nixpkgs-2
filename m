From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] signalbackup-tools: 20230429 -> 20230508-1
Date: Sun, 30 Apr 2023 05:31:37 +0000
Message-ID: <229060.patch.8950bdb5fa94@nixpkgs.nixlore.dev>
In-Reply-To: <229060@nixpkgs.nixlore.dev>
References: <229060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229060/commits/8950bdb5fa94acdecb7d5ee3dedcb37ebdd76742
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bepaald/signalbackup-tools/compare/20230429...20230508-1
---
 .../instant-messengers/signalbackup-tools/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
index 5e9940e43a31..835ef8a70bc4 100644
--- a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
@@ -2,13 +2,13 @@
 
 (if stdenv.isDarwin then darwin.apple_sdk_11_0.clang14Stdenv else stdenv).mkDerivation rec {
   pname = "signalbackup-tools";
-  version = "20230429";
+  version = "20230508-1";
 
   src = fetchFromGitHub {
     owner = "bepaald";
     repo = pname;
     rev = version;
-    hash = "sha256-uOZfEZ5Wf+4lz5FxPqsockAIA/um61OZ6mvjj51BGkg=";
+    hash = "sha256-0kkbJGZEnB6bL+aNhHpSI2oHpsVmju3OEFG7mitKBsc=";
   };
 
   postPatch = ''
