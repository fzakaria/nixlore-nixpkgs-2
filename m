From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] php.extensions.couchbase: update `src` attribute
Date: Sat, 24 Dec 2022 18:36:45 +0000
Message-ID: <207605.patch.8d68955f99b2@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/8d68955f99b2ad19023f23073d75e8c3e643b845
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it can be automatically updated with `nix-update`
---
 pkgs/development/php-packages/couchbase/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/couchbase/default.nix b/pkgs/development/php-packages/couchbase/default.nix
index d87985ab1217..2ff867348db5 100644
--- a/pkgs/development/php-packages/couchbase/default.nix
+++ b/pkgs/development/php-packages/couchbase/default.nix
@@ -25,6 +25,7 @@ buildPecl {
   ];
 
   meta = with lib; {
+    changelog = "https://github.com/couchbase/php-couchbase/releases/tag/v${version}";
     description = "Couchbase Server PHP extension";
     license = licenses.asl20;
     homepage = "https://docs.couchbase.com/php-sdk/current/project-docs/sdk-release-notes.html";
