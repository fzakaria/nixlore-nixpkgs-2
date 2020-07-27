From: "albakham" <dev@geber.ga>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-music: 0.11.0 -> 0.11.7
Date: Mon, 27 Jul 2020 12:52:51 +0000
Message-ID: <93970.patch.716ffb420c4c@nixpkgs.nixlore.dev>
In-Reply-To: <93970@nixpkgs.nixlore.dev>
References: <93970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93970/commits/716ffb420c4c93c3fe475b35503a60ff72d7ea3f
X-GitHub-Login: albakham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sublime-music/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
index 515a653d6bc9..7e3c1b9164f1 100644
--- a/pkgs/applications/audio/sublime-music/default.nix
+++ b/pkgs/applications/audio/sublime-music/default.nix
@@ -9,11 +9,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sublime-music";
-  version = "0.11.0";
+  version = "0.11.7";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1rnjc8pjfaq67mq10gy939g77azc80lxf77s9nsaxds4q5j1yrl2";
+    sha256 = "1x6b02gw46gp6qcgv67j7k3gr1dpfczbyma6dxanag8pnpqrj8qi";
   };
 
   nativeBuildInputs = [
