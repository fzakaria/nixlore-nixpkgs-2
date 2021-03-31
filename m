From: "Lars Rasmusson" <Lars.Rasmusson@ri.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] coqPackages.coq-ext-lib: add Coq 8.13
Date: Wed, 31 Mar 2021 11:01:21 +0000
Message-ID: <118134.patch.98a1b7fa24db@nixpkgs.nixlore.dev>
In-Reply-To: <118134@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134/commits/98a1b7fa24dbe4354aa75a1f5b2551cdf593e69c
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-ext-lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-ext-lib/default.nix b/pkgs/development/coq-modules/coq-ext-lib/default.nix
index 8acb0643781d..6ba798ac328b 100644
--- a/pkgs/development/coq-modules/coq-ext-lib/default.nix
+++ b/pkgs/development/coq-modules/coq-ext-lib/default.nix
@@ -5,7 +5,7 @@ with lib; mkCoqDerivation rec {
   owner = "coq-ext-lib";
   inherit version;
   defaultVersion = with versions; switch coq.coq-version [
-    { case = range "8.8" "8.12"; out = "0.11.3"; }
+    { case = range "8.8" "8.13"; out = "0.11.3"; }
     { case = "8.7";              out = "0.9.7"; }
     { case = "8.6";              out = "0.9.5"; }
     { case = "8.5";              out = "0.9.4"; }
