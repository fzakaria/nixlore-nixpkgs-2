From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/80] dnss: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:03 +0000
Message-ID: <601985.patch.2d347a1de4ab@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/2d347a1de4ab625768996b454e082f2821352841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnss/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dn/dnss/package.nix b/pkgs/by-name/dn/dnss/package.nix
index 155c816f31c7..fba691684665 100644
--- a/pkgs/by-name/dn/dnss/package.nix
+++ b/pkgs/by-name/dn/dnss/package.nix
@@ -16,6 +16,8 @@ buildGoModule {
 
   vendorHash = "sha256-d9aGSBRblkvH5Ixw3jpbgC8lMW/qEYNJfLTVeUlos7A=";
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Daemon for using DNS over HTTPS";
     homepage = "https://blitiri.com.ar/git/r/dnss/";
