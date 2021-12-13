From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages.category-theory: Set highest compatibility to coq 8.14
Date: Mon, 13 Dec 2021 16:04:57 +0000
Message-ID: <150559.patch.e4410713b293@nixpkgs.nixlore.dev>
In-Reply-To: <150559@nixpkgs.nixlore.dev>
References: <150559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150559/commits/e4410713b29390a3f79787e671def18064a5b469
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/category-theory/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/category-theory/default.nix b/pkgs/development/coq-modules/category-theory/default.nix
index d24cf1479307..b94b2dd7d4a5 100644
--- a/pkgs/development/coq-modules/category-theory/default.nix
+++ b/pkgs/development/coq-modules/category-theory/default.nix
@@ -14,7 +14,7 @@ with lib; mkCoqDerivation {
 
   inherit version;
   defaultVersion = with versions; switch coq.coq-version [
-    { case = range "8.10" "8.13"; out = "20210730"; }
+    { case = range "8.10" "8.14"; out = "20210730"; }
     { case = range "8.8" "8.9"; out = "20190414"; }
     { case = range "8.6" "8.7"; out = "20180709"; }
   ] null;
