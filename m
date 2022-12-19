From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.tpm2-pytss: 1.2.0 -> 2.0.0
Date: Mon, 19 Dec 2022 09:15:31 +0000
Message-ID: <206826.patch.9cf8875ab07d@nixpkgs.nixlore.dev>
In-Reply-To: <206826@nixpkgs.nixlore.dev>
References: <206826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206826/commits/9cf8875ab07d387d053487e79bdcf3f97146a4e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tpm2-pytss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index 8f8d49d34f1a..947a26f4c8df 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage rec {
   pname = "tpm2-pytss";
-  version = "1.2.0";
+  version = "2.0.0";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-OgWWTjcj3Qd4dSaCwY+fuRQpLSFn4+9o11kPR9n8a54=";
+    sha256 = "sha256-iN5ePKMnYh1VzGbKtwdIx1tG74T+8ax/AqDGgermr90=";
   };
 
   nativeBuildInputs = [
