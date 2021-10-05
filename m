From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/79] nixos/containers-next: s/literalExample/literalExpression/g
Date: Tue, 05 Oct 2021 19:47:03 +0000
Message-ID: <140669.patch.d4a16d50e8e1@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/d4a16d50e8e1dff8f6c6c19783cb7522330cc2b3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers-next/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 935e0acca646..e2338615a545 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -65,7 +65,7 @@ let
         hostAddresses = mkOption {
           default = [];
           type = types.listOf types.str;
-          example = literalExample (
+          example = literalExpression (
             if v == 4 then ''[ "10.151.1.1/24" ]''
             else ''[ "fd23::/64" ]''
           );
@@ -77,7 +77,7 @@ let
         containerPool = mkOption {
           default = [];
           type = types.listOf types.str;
-          example = literalExample (
+          example = literalExpression (
             if v == 4 then ''[ "10.151.1.2/24" ]''
             else ''[ "fd23::2/64" ]''
           );
@@ -358,7 +358,7 @@ in {
 
           forwardPorts = mkOption {
             default = [];
-            example = literalExample
+            example = literalExpression
               ''
                 [
                   { containerPort = 80; hostPort = 8080; protocol = "tcp"; }
