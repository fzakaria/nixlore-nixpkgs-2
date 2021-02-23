From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] grap: Get rid of trailing spaces
Date: Tue, 23 Feb 2021 14:46:26 +0000
Message-ID: <114129.patch.0823920c207b@nixpkgs.nixlore.dev>
In-Reply-To: <114129@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129/commits/0823920c207b27ab88e1a5040eb9189070655ca5
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/grap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
index 4e8ac1179523..a0572758aae6 100644
--- a/pkgs/tools/security/grap/default.nix
+++ b/pkgs/tools/security/grap/default.nix
@@ -17,13 +17,13 @@ stdenv.mkDerivation rec {
     flex
     python3
   ];
-  
+
   buildInputs = [
     boost.all
     libseccomp
     swig4
   ];
-  
+
   strictDeps = true;
 
   cmakeFlags = [
