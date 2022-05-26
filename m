From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2022-05-18 -> 2022-05-24
Date: Thu, 26 May 2022 01:25:54 +0000
Message-ID: <174647.patch.08d5797bfcd2@nixpkgs.nixlore.dev>
In-Reply-To: <174647@nixpkgs.nixlore.dev>
References: <174647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174647/commits/08d5797bfcd2baa048cf81f40dccc2b60fc70895
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/exploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index 8ac6771f3589..0ece7cf8b73d 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2022-05-18";
+  version = "2022-05-24";
 
   src = fetchFromGitHub {
     owner = "offensive-security";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-E2QPeSlsJCRhnwgxr1NerLkSFbLLaTSLl8oeYsHQM+U=";
+    sha256 = "sha256-UKGiOSVuEsZlGLjgG6iMd5nrUBXfs3YIEJ7ec95Odt0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
