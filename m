From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dupeguru: Use pyqt5_sip from python3.pkgs
Date: Tue, 15 Feb 2022 09:31:58 +0000
Message-ID: <160125.patch.d055f4860251@nixpkgs.nixlore.dev>
In-Reply-To: <160125@nixpkgs.nixlore.dev>
References: <160125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160125/commits/d055f486025159f5d1693a2f341578550cabc8a9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dupeguru/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
index 2cc0c588b111..6bc290809832 100644
--- a/pkgs/applications/misc/dupeguru/default.nix
+++ b/pkgs/applications/misc/dupeguru/default.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
 
   pythonPath = with python3Packages; [
     pyqt5
-    pyqt5.pyqt5_sip
+    pyqt5_sip
     send2trash
     sphinx
     polib
