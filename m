From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/ntfy-webpush/default.nix
Date: Mon, 02 Aug 2021 10:30:13 +0000
Message-ID: <132404.patch.452584f9a30b@nixpkgs.nixlore.dev>
In-Reply-To: <132404@nixpkgs.nixlore.dev>
References: <132404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132404/commits/452584f9a30bb451889d4962d324a04bb5eb0fa4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy-webpush/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ntfy-webpush/default.nix b/pkgs/tools/misc/ntfy-webpush/default.nix
index 996319abb601..27559dabbddf 100644
--- a/pkgs/tools/misc/ntfy-webpush/default.nix
+++ b/pkgs/tools/misc/ntfy-webpush/default.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonPackage rec {
   ];
 
   # no tests, just a script
-  doChecks = false;
+  doCheck = false;
 
   meta = with lib; {
     description = "cloudbell webpush notification support for ntfy";
