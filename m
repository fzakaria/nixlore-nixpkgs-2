From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libadwaita: enable strictDeps
Date: Sun, 13 Dec 2026 20:14:08 +0000
Message-ID: <601993.patch.f6b1c6b9422f@nixpkgs.nixlore.dev>
In-Reply-To: <601993@nixpkgs.nixlore.dev>
References: <601993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601993/commits/f6b1c6b9422fcee13be9d2cb985c98d4e095f96b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libadwaita/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index b6c6f5f3bfda..719ba78fa4e0 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     ministream
     fribidi
   ];
+  strictDeps = true;
 
   propagatedBuildInputs = [
     gtk4
