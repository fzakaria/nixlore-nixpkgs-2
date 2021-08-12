From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] profetch: update version to suit recomendations
Date: Thu, 12 Aug 2021 11:36:14 +0000
Message-ID: <133616.patch.e9f95216eac3@nixpkgs.nixlore.dev>
In-Reply-To: <133616@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616/commits/e9f95216eac352de29d32f3b6c61f31fc036bd53
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/tools/misc/profetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
index 13b680694010..727647463972 100644
--- a/pkgs/tools/misc/profetch/default.nix
+++ b/pkgs/tools/misc/profetch/default.nix
@@ -3,7 +3,7 @@
 
 stdenv.mkDerivation rec {
   pname = "profetch";
-  version = "v0.1.6";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "RustemB";
