From: "Derek Kulinski" <derek.kulinski@teradata.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-swag: enable automatic updating by r-ryantm
Date: Wed, 26 Jan 2022 04:34:58 +0000
Message-ID: <156811.patch.6d5085d5deeb@nixpkgs.nixlore.dev>
In-Reply-To: <156811@nixpkgs.nixlore.dev>
References: <156811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156811/commits/6d5085d5deeb936fcd61732213821a4dcb7e65c9
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-swag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-swag/default.nix b/pkgs/development/tools/go-swag/default.nix
index 0a0eb41d6131..5bd02fb27dfb 100644
--- a/pkgs/development/tools/go-swag/default.nix
+++ b/pkgs/development/tools/go-swag/default.nix
@@ -7,7 +7,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "swaggo";
     repo = "swag";
-    rev = "df209afeed2334a97c83aff34ea7abcad85c31f6";
+    rev = "v${version}";
     sha256 = "17pmcfkcmgjvs4drs0fyhp2m39gw83s0ck3rdzdkgdhrbhva9ksx";
   };
 
