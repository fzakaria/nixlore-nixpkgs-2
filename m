From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.aiocache: fix module name
Date: Fri, 10 Feb 2023 22:08:57 +0000
Message-ID: <215739.patch.f82355f05053@nixpkgs.nixlore.dev>
In-Reply-To: <215739@nixpkgs.nixlore.dev>
References: <215739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215739/commits/f82355f05053a0c3087beb01478e19f19a511088
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiocache/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index cca2c68c52fa..105ebc9188ea 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   passthru.optional-dependencies = {
     redis = [
-      redis
+      aioredis
     ];
     msgpack = [
       msgpack
