From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2022-06-04 -> 2022-06-11
Date: Sat, 11 Jun 2022 09:16:31 +0000
Message-ID: <177265.patch.3aa7a7192d92@nixpkgs.nixlore.dev>
In-Reply-To: <177265@nixpkgs.nixlore.dev>
References: <177265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177265/commits/3aa7a7192d929e358ecdaadf3313dd70f0cb05ec
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/exploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index 8847f5aeca43..df1972267f15 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2022-06-04";
+  version = "2022-06-11";
 
   src = fetchFromGitHub {
     owner = "offensive-security";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-FJg87YWGKZxGgwr14Z+FAIWzgiZR63sFBn4+CpMyQUs=";
+    hash = "sha256-nquqOmQYuEcvHYTkf+90kyAfVkVdZ0Z2I67+R5hmn1o=";
   };
 
   nativeBuildInputs = [
