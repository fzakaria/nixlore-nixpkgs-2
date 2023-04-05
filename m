From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Remove anchor from changelog URL
Date: Wed, 05 Apr 2023 19:16:14 +0000
Message-ID: <224858.patch.bb1795a9ba2f@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/bb1795a9ba2fab6757411567ea720faf4d1df091
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalingo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
index e5da9352812d..00cb872a17ed 100644
--- a/pkgs/development/tools/scalingo/default.nix
+++ b/pkgs/development/tools/scalingo/default.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Command Line client for Scalingo PaaS";
     homepage = "https://doc.scalingo.com/platform/cli/start";
-    changelog = "https://github.com/Scalingo/cli/blob/master/CHANGELOG.md#1282";
+    changelog = "https://github.com/Scalingo/cli/blob/master/CHANGELOG.md";
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ cimm ];
     platforms = with lib.platforms; unix;
