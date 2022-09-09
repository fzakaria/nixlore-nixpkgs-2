From: =?utf-8?q?=C5=81ukasz_Jan_Niemier?= <lukasz@niemier.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: typo
Date: Fri, 09 Sep 2022 11:28:41 +0000
Message-ID: <190477.patch.b92e2fc90f40@nixpkgs.nixlore.dev>
In-Reply-To: <190477@nixpkgs.nixlore.dev>
References: <190477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190477/commits/b92e2fc90f407f8cdeb3a015eb5db89c50facfc1
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bhankas <relekarpayas@gmail.com>
---
 pkgs/development/beam-modules/fetch-mix-deps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
index 1060528ad73c..e981b26554f5 100644
--- a/pkgs/development/beam-modules/fetch-mix-deps.nix
+++ b/pkgs/development/beam-modules/fetch-mix-deps.nix
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (attrs // {
   inherit patches;
 
   buildPhase = ''
-    runHoop preBuild
+    runHook preBuild
     mix deps.get --only ${mixEnv}
     runHook postBuild
   '';
