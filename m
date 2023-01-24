From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxgw-wenkai: 1.245.1 -> 1.250
Date: Tue, 24 Jan 2023 09:53:30 +0000
Message-ID: <212403.patch.4ab5d9a54371@nixpkgs.nixlore.dev>
In-Reply-To: <212403@nixpkgs.nixlore.dev>
References: <212403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212403/commits/4ab5d9a5437131e70ebd9e5013f7cca3c0341993
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/lxgw-wenkai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/lxgw-wenkai/default.nix b/pkgs/data/fonts/lxgw-wenkai/default.nix
index bb36d9a920a5..7fa7b61d64aa 100644
--- a/pkgs/data/fonts/lxgw-wenkai/default.nix
+++ b/pkgs/data/fonts/lxgw-wenkai/default.nix
@@ -2,7 +2,7 @@
 
 fetchzip rec {
   pname = "lxgw-wenkai";
-  version = "1.245.1";
+  version = "1.250";
 
   url = "https://github.com/lxgw/LxgwWenKai/releases/download/v${version}/lxgw-wenkai-v${version}.tar.gz";
 
@@ -15,7 +15,7 @@ fetchzip rec {
     shopt -u extglob dotglob
   '';
 
-  hash = "sha256-4RQ+aqAZPQH3t6v2KvrNWgYT3J3uMuY34XTuvyLEOeI=";
+  hash = "sha256-kzV+1rWVxvQXR/WxlM/AmmBMtyOtWGWtw88DHCBjkuc=";
 
   meta = with lib; {
     homepage = "https://lxgw.github.io/";
