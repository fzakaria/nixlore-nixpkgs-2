From: "Mikhail Fomichev" <fomichevmi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchmavenartifact: switch maven repository to https
Date: Mon, 27 Jul 2020 11:55:57 +0000
Message-ID: <93966.patch.b632706fa0e2@nixpkgs.nixlore.dev>
In-Reply-To: <93966@nixpkgs.nixlore.dev>
References: <93966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93966/commits/b632706fa0e2e390793bad346dbd190b81d7c380
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchmavenartifact/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
index 583a9ea396cf..f2252a74a0aa 100644
--- a/pkgs/build-support/fetchmavenartifact/default.nix
+++ b/pkgs/build-support/fetchmavenartifact/default.nix
@@ -3,7 +3,7 @@
 { fetchurl, stdenv }:
 let
   defaultRepos = [
-    "http://repo1.maven.org/maven2"
+    "https://repo1.maven.org/maven2"
     "http://oss.sonatype.org/content/repositories/releases"
     "http://oss.sonatype.org/content/repositories/public"
     "http://repo.typesafe.com/typesafe/releases"
