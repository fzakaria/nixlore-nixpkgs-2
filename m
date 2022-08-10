From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fancypp: 2021-04-08 -> unstable-2021-04-08
Date: Wed, 10 Aug 2022 02:47:30 +0000
Message-ID: <185858.patch.1e2b2255d778@nixpkgs.nixlore.dev>
In-Reply-To: <185858@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858/commits/1e2b2255d7780498fbc5e2a2e63cf215040c2d5d
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fancypp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fancypp/default.nix b/pkgs/development/libraries/fancypp/default.nix
index a4fe5cc70af2..f93ab77c63de 100644
--- a/pkgs/development/libraries/fancypp/default.nix
+++ b/pkgs/development/libraries/fancypp/default.nix
@@ -5,7 +5,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "fancypp";
-  version = "2021-04-08";
+  version = "unstable-2021-04-08";
 
   src = fetchFromGitHub {
     owner = "Curve";
