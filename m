From: "realweezerfan93" <22036195+rwf93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Update masscan to latest
Date: Tue, 07 Mar 2023 00:22:29 +0000
Message-ID: <219905.patch.6ae79dc8ee00@nixpkgs.nixlore.dev>
In-Reply-To: <219905@nixpkgs.nixlore.dev>
References: <219905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219905/commits/6ae79dc8ee00bd723b724314ce9cb6a46742770c
X-GitHub-Login: rwf93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/masscan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
index b7924936d6ca..3d80317d2abe 100644
--- a/pkgs/tools/security/masscan/default.nix
+++ b/pkgs/tools/security/masscan/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "masscan";
-  version = "1.3.2";
+  version = "144c527ed55275ee9fbb80bb14fbb5e3fcff3b7e";
 
   src = fetchFromGitHub {
     owner = "robertdavidgraham";
     repo = "masscan";
     rev = version;
-    sha256 = "sha256-mnGC/moQANloR5ODwRjzJzBa55OEZ9QU+9WpAHxQE/g=";
+    sha256 = "sha256-pWrqldvdlPbA4dE9o+O8S+nhY1w7vVLkL95j9RFwAy0=";
   };
 
   postPatch = lib.optionalString stdenv.isDarwin ''
@@ -57,4 +57,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ rnhmjoj ];
   };
-}
+}
\ No newline at end of file
