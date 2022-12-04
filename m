From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tests.trivial-builders.references: add ShamrockLee as a maintainer
Date: Sun, 04 Dec 2022 11:40:28 +0000
Message-ID: <204462.patch.9fba2b0fd747@nixpkgs.nixlore.dev>
In-Reply-To: <204462@nixpkgs.nixlore.dev>
References: <204462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204462/commits/9fba2b0fd747924afdeb8c645ea317a226c443e7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/test/references/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/trivial-builders/test/references/default.nix b/pkgs/build-support/trivial-builders/test/references/default.nix
index 6b5e91b9a4e2..3e21c905321e 100644
--- a/pkgs/build-support/trivial-builders/test/references/default.nix
+++ b/pkgs/build-support/trivial-builders/test/references/default.nix
@@ -118,6 +118,7 @@ testers.nixosTest {
   meta = {
     maintainers = with lib.maintainers; [
       roberth
+      ShamrockLee
     ];
   };
 }
