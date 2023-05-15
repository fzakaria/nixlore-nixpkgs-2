From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemacs: 5.4.1c -> 6.1.1b
Date: Mon, 15 May 2023 16:06:01 +0000
Message-ID: <232062.patch.50be5716ca09@nixpkgs.nixlore.dev>
In-Reply-To: <232062@nixpkgs.nixlore.dev>
References: <232062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232062/commits/50be5716ca095d676499b19ce7ddb5ddd7dff49f
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/qemacs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
index 6960ecb3d34e..67f8f6825aa0 100644
--- a/pkgs/applications/editors/qemacs/default.nix
+++ b/pkgs/applications/editors/qemacs/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qemacs";
-  version = "5.4.1c";
+  version = "6.1.1b";
 
   src = fetchFromGitHub {
     owner = "qemacs";
     repo = "qemacs";
-    rev = "216b3ff8b77ff138aec22045522d5601b7390e58";
-    hash = "sha256-ngVaZZdr/Ym9YswLqzUtDytC0K7L9mKgORopLghGH3k=";
+    rev = "06b3d373bbcc52b51ccb438bf3cab38a49492ff0";
+    hash = "sha256-Z4BbA8W3bYdw+cHgI24r55OP1Olr3GwKLlfRxjy45i8=";
   };
 
   postPatch = ''
