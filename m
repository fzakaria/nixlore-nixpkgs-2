From: "Antoine Martin" <antoine@alarsyo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocrmypdf: remove useless disable line
Date: Wed, 14 Jul 2021 13:06:26 +0000
Message-ID: <130175.patch.6038ee544a25@nixpkgs.nixlore.dev>
In-Reply-To: <130175@nixpkgs.nixlore.dev>
References: <130175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130175/commits/6038ee544a2584256247b766e7aa247755012776
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages is always python3
---
 pkgs/tools/text/ocrmypdf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
index 688a83de8fd8..e43d3fdf16ce 100644
--- a/pkgs/tools/text/ocrmypdf/default.nix
+++ b/pkgs/tools/text/ocrmypdf/default.nix
@@ -31,7 +31,6 @@ in
 buildPythonApplication rec {
   pname = "ocrmypdf";
   version = "12.3.0";
-  disabled = ! python3Packages.isPy3k;
 
   src = fetchFromGitHub {
     owner = "jbarlow83";
