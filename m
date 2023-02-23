From: "Ken Matsui" <26405363+ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poac: reflect domain and organization name changes
Date: Thu, 23 Feb 2023 09:37:35 +0000
Message-ID: <217816.patch.051f4841e811@nixpkgs.nixlore.dev>
In-Reply-To: <217816@nixpkgs.nixlore.dev>
References: <217816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217816/commits/051f4841e8113b0a8f3b1d6d4f35a50ddade8b5a
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/poac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
index ffe1eaf6a483..3d53c4ab1a05 100644
--- a/pkgs/development/tools/poac/default.nix
+++ b/pkgs/development/tools/poac/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   version = "0.5.1";
 
   src = fetchFromGitHub {
-    owner = "poacpm";
+    owner = "poac-dev";
     repo = pname;
     rev = version;
     sha256 = "sha256-JgGa7lomDvZG5HLxGJMALcezjnZprexJDTxyTUjLetg=";
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    homepage = "https://poac.pm";
+    homepage = "https://poac.dev";
     description = "Package Manager for C++";
     license = licenses.asl20;
     maintainers = with maintainers; [ ken-matsui ];
