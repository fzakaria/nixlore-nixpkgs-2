From: "Alex Kwiatkowski" <alex+git@fremantle.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update insomnia 2022.7.5 -> 2023.1.0
Date: Sat, 18 Mar 2023 06:33:14 +0000
Message-ID: <221783.patch.3b8dfab7dc27@nixpkgs.nixlore.dev>
In-Reply-To: <221783@nixpkgs.nixlore.dev>
References: <221783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221783/commits/3b8dfab7dc270cf5c0f201c9d9fd0c506239b8d6
X-GitHub-Login: rupurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/insomnia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
index 8c6c2c73c2ca..7b4436a5111c 100644
--- a/pkgs/development/web/insomnia/default.nix
+++ b/pkgs/development/web/insomnia/default.nix
@@ -15,7 +15,7 @@ let
   ];
 in stdenv.mkDerivation rec {
   pname = "insomnia";
-  version = "2022.7.5";
+  version = "2023.1.0";
 
   src = fetchurl {
     url =
