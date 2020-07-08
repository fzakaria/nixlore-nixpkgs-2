From: "Diego Rodriguez" <dr.elhombrechile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgot to bump the version
Date: Wed, 08 Jul 2020 23:46:00 +0000
Message-ID: <92753.patch.138ec87a318b@nixpkgs.nixlore.dev>
In-Reply-To: <92753@nixpkgs.nixlore.dev>
References: <92753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92753/commits/138ec87a318b22fe087437f892ee549c8bea2020
X-GitHub-Login: Chili-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/eksctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/eksctl/default.nix b/pkgs/tools/admin/eksctl/default.nix
index bebf977991fd..afd259bb1ba2 100644
--- a/pkgs/tools/admin/eksctl/default.nix
+++ b/pkgs/tools/admin/eksctl/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "eksctl";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "weaveworks";
