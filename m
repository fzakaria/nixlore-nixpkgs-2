From: "uniquepointer" <uniquepointer@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] your-editor: 1203 -> 1206
Date: Tue, 09 Nov 2021 20:01:57 +0000
Message-ID: <145241.patch.1e5411b2fbb1@nixpkgs.nixlore.dev>
In-Reply-To: <145241@nixpkgs.nixlore.dev>
References: <145241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145241/commits/1e5411b2fbb1fdf156491adf848c2a7cb9df69b6
X-GitHub-Login: uniquepointer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump to 1206
---
 pkgs/applications/editors/your-editor/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
index a191943c3fd6..4d444e692291 100644
--- a/pkgs/applications/editors/your-editor/default.nix
+++ b/pkgs/applications/editors/your-editor/default.nix
@@ -2,13 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "your-editor";
-  version = "1203";
+  version = "1206";
 
   src = fetchFromGitHub {
     owner = "kammerdienerb";
     repo = "yed";
-    rev = "608418f2037dc4ef5647e69fcef45302c50f138c";
-    sha256 = "KqK2lcDTn91aCFJIDg+h+QsTrl7745So5aiKCxPkeh4=";
+    rev = "6cdd99fe1359899b26d8967bd376fd5caa5451eb";
+    sha256 = "0XECSolW/xPXd1v3sv9HbJMWuHGnwCOwmHoPNCUsE+w=";
+
   };
 
   installPhase = ''
