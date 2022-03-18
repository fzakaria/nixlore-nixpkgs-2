From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/omnisharp-roslyn/default.nix
Date: Fri, 18 Mar 2022 19:16:32 +0000
Message-ID: <164761.patch.8cc8898f33cb@nixpkgs.nixlore.dev>
In-Reply-To: <164761@nixpkgs.nixlore.dev>
References: <164761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164761/commits/8cc8898f33cb2b5659291699771bf683cd44b649
X-GitHub-Login: planetbeldar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/omnisharp-roslyn/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index 26c0115ac8ff..a3f3c7ce4403 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -63,7 +63,6 @@ let
   '';
 
 in stdenv.mkDerivation rec {
-
   pname = "omnisharp-roslyn";
   version = "1.38.1";
 
