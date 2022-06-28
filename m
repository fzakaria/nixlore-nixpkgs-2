From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] awscli2: 2.7.8 -> 2.7.9
Date: Tue, 28 Jun 2022 00:25:07 +0000
Message-ID: <179393.patch.2bd1a2604bb6@nixpkgs.nixlore.dev>
In-Reply-To: <179393@nixpkgs.nixlore.dev>
References: <179393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179393/commits/2bd1a2604bb61553fb639c3c2c14babcf819f85b
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a25847ddaa967ef6f5ba39a4637f5501f508c0b6)
---
 pkgs/tools/admin/awscli2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index fa61df14173c..d772d1d16e4f 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -29,7 +29,7 @@ let
 in
 with py.pkgs; buildPythonApplication rec {
   pname = "awscli2";
-  version = "2.7.8"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.7.9"; # N.B: if you change this, check if overrides are still up-to-date
 
   src = fetchFromGitHub {
     owner = "aws";
