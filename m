From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2023-08-24 -> 2023-08-25
Date: Fri, 25 Aug 2023 11:03:03 +0000
Message-ID: <251347.patch.8203aec636fe@nixpkgs.nixlore.dev>
In-Reply-To: <251347@nixpkgs.nixlore.dev>
References: <251347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251347/commits/8203aec636fe63cbf35f451b775812d73461ba47
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/exploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
index 1ab7fba070849..11351f56e239e 100644
--- a/pkgs/tools/security/exploitdb/default.nix
+++ b/pkgs/tools/security/exploitdb/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "exploitdb";
-  version = "2023-08-24";
+  version = "2023-08-25";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-iL0RfcTOKQ3c3UErfAE0efi4HXJYHUP6RFcgDzeGJqU=";
+    hash = "sha256-kDwhmkx+nxqtpyKp9mmnTbu6pzGL/J4/NP2mojljgws=";
   };
 
   nativeBuildInputs = [
