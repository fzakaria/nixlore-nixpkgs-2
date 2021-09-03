From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] codeql: update homepage
Date: Fri, 03 Sep 2021 14:26:11 +0000
Message-ID: <136592.patch.f9ae94032f8b@nixpkgs.nixlore.dev>
In-Reply-To: <136592@nixpkgs.nixlore.dev>
References: <136592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136592/commits/f9ae94032f8b73191b06201e1d7ed3bcd606b7a7
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/codeql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index 66cd8a7217c0..9849616f0424 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Semantic code analysis engine";
-    homepage = "https://semmle.com/codeql";
+    homepage = "https://codeql.github.com";
     maintainers = [ maintainers.dump_stack ];
     license = licenses.unfree;
   };
