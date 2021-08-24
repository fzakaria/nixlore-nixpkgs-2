From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/harfbuzz/default.nix
Date: Tue, 24 Aug 2021 08:50:14 +0000
Message-ID: <135529.patch.bb2195af9da2@nixpkgs.nixlore.dev>
In-Reply-To: <135529@nixpkgs.nixlore.dev>
References: <135529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135529/commits/bb2195af9da26132331b7227f0e72ea76ad8c775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <931189261@qq.com>
---
 pkgs/development/libraries/harfbuzz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 770a4c0d64d5..e94fcc5ece9d 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -32,7 +32,7 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "harfbuzz${optionalString withIcu "-icu"}";
+  pname = "harfbuzz${optionalString withIcu "-icu"}";
   inherit version;
 
   src = fetchFromGitHub {
