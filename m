From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 22 May 2023 13:43:59 +0000
Message-ID: <233428.patch.75b0d82df73a@nixpkgs.nixlore.dev>
In-Reply-To: <233428@nixpkgs.nixlore.dev>
References: <233428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233428/commits/75b0d82df73a3bef9215ce958997be7558145efc
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/shairport-sync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
index 0325b350ace7..2a160ab9ab88 100644
--- a/pkgs/servers/shairport-sync/default.nix
+++ b/pkgs/servers/shairport-sync/default.nix
@@ -39,13 +39,13 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "4.2";
   pname = "shairport-sync";
+  version = "4.2";
 
   src = fetchFromGitHub {
-    rev = "refs/tags/${version}";
     repo = "shairport-sync";
     owner = "mikebrady";
+    rev = "refs/tags/${version}";
     hash = "sha256-ru2iaXSgS+w2ktqGLGC9SiYztkmmOQVzHaeLwMqvMzk=";
   };
 
