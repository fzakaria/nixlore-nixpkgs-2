From: "Marin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kitty-themes: 2022-05-04 -> 2022-08-11
Date: Sun, 14 Aug 2022 01:03:58 +0000
Message-ID: <186552.patch.3e459f9e0fc6@nixpkgs.nixlore.dev>
In-Reply-To: <186552@nixpkgs.nixlore.dev>
References: <186552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186552/commits/3e459f9e0fc66b895d20de9d408ee7129bc80227
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update kitty-themes. This adds some extra themes like Github Dark.
---
 pkgs/misc/kitty-themes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/kitty-themes/default.nix b/pkgs/misc/kitty-themes/default.nix
index 7c794122e9b4..07bfe8845529 100644
--- a/pkgs/misc/kitty-themes/default.nix
+++ b/pkgs/misc/kitty-themes/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = pname;
-    rev = "fb48041b0ff5ce60e8f10e7067a407ad99a4862e";
+    rev = "72cf0dc4338ab1ad85f5ed93fdb13318916cae14";
     sha256 = "/JCLty73YHsTkNxZP6EwhhoiHi2HjtyMZphAPhHe5h0=";
   };
 
