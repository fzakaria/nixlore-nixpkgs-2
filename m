From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] easyjson: remove enableParallelBuilding = true
Date: Mon, 17 Aug 2020 02:30:10 +0000
Message-ID: <95639.patch.d1bb93616576@nixpkgs.nixlore.dev>
In-Reply-To: <95639@nixpkgs.nixlore.dev>
References: <95639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95639/commits/d1bb9361657651f262e8f798f89fb76787fc5ece
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/easyjson/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/easyjson/default.nix b/pkgs/development/tools/easyjson/default.nix
index 72d04d074913..f7bd4d2037d7 100644
--- a/pkgs/development/tools/easyjson/default.nix
+++ b/pkgs/development/tools/easyjson/default.nix
@@ -13,8 +13,6 @@ buildGoPackage {
     sha256 = "0q85h383mhbkcjm2vqm72bi8n2252fv3c56q3lclzb8n2crnjcdk";
   };
 
-  enableParallelBuilding = true;
-
   meta = with stdenv.lib; {
     homepage = "https://github.com/mailru/easyjson";
     description = "Fast JSON serializer for golang";
