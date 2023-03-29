From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
Date: Wed, 29 Mar 2023 21:09:04 +0000
Message-ID: <223793.patch.132c838c529d@nixpkgs.nixlore.dev>
In-Reply-To: <223793@nixpkgs.nixlore.dev>
References: <223793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223793/commits/132c838c529d9a09d8727a6049dc7bf1bd2d1814
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/reason-native/tests/console/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix b/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
index bb26ae194961..fc7f1891339b 100644
--- a/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
+++ b/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
   src = ./.;
 
-  duneVersion = "2";
+  duneVersion = "3";
 
   buildInputs = [
     reason
