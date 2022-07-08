From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/37] wails: fix vendor hash
Date: Fri, 08 Jul 2022 11:59:05 +0000
Message-ID: <180704.patch.23373156e5de@nixpkgs.nixlore.dev>
In-Reply-To: <180704@nixpkgs.nixlore.dev>
References: <180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180704/commits/23373156e5de810e73564182c97335a510dc1496
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wails/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
index 51de7ae38708..d4dd96d3c544 100644
--- a/pkgs/development/tools/wails/default.nix
+++ b/pkgs/development/tools/wails/default.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
     sha256 = "sha256-KelPMb0ANEh0eW0vBGMydrwWm93wiwcIBoOetQ6EJgM=";
   } + "/v2";
 
-  vendorSha256 = "sha256-rrwlFZQT7sHhUqtU4UzwEqZbjWd/1fudfj/xdTGFUmQ=";
+  vendorSha256 = "sha256-QpBFsIDjE8ycMqNhGRcMGq9e3L11jl1zMuiEBM9DrHE=";
 
   proxyVendor = true;
 
