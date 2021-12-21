From: "Redeveder" <46041665+luhuaei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/besttrace/default.nix
Date: Tue, 21 Dec 2021 12:24:38 +0000
Message-ID: <151567.patch.1c0aa080b894@nixpkgs.nixlore.dev>
In-Reply-To: <151567@nixpkgs.nixlore.dev>
References: <151567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151567/commits/1c0aa080b8948c587a1bee63e4c73eaf4aee9da7
X-GitHub-Login: luhuaei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Girol <symphorien@users.noreply.github.com>
---
 pkgs/tools/networking/besttrace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/besttrace/default.nix b/pkgs/tools/networking/besttrace/default.nix
index cc939dcd739a..121c1c95a146 100644
--- a/pkgs/tools/networking/besttrace/default.nix
+++ b/pkgs/tools/networking/besttrace/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.ipip.net/product/client.html#besttrace";
     description = "IPIP.net 开发的加强版 traceroute，附带链路可视化";
-    license = "custom";
+    license = licenses.unfree;
     platforms = platforms.linux;
   };
 }
