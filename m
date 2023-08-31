From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/45] shared-mime-info: 2.2 -> 2.2-37-g9b8ad99
Date: Thu, 31 Aug 2023 13:43:19 +0000
Message-ID: <252574.patch.2940ceac96e1@nixpkgs.nixlore.dev>
In-Reply-To: <252574@nixpkgs.nixlore.dev>
References: <252574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252574/commits/2940ceac96e1989e5d0b606bda1359e14affc5f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/shared-mime-info/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
index 197793db6c66f..2aad5e96b2cc3 100644
--- a/pkgs/data/misc/shared-mime-info/default.nix
+++ b/pkgs/data/misc/shared-mime-info/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "shared-mime-info";
-  version = "2.2";
+  version = "2.2-37-g9b8ad99";
 
   outputs = [ "out" "dev" ];
 
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "xdg";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-QrRe/DcjpTMejHXDSOLbjpJywod8qIjP6/leTZ21rhE=";
+    rev = "9b8ad99a33973e5ed70ad698f9a89f5779e19f16";
+    sha256 = "sha256-9nl68gLn+IdBIeUebgCaJ1ZH9RwTnK/xLCRwJJAhXYk=";
   };
 
   nativeBuildInputs = [
