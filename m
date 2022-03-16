From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/security/melt/default.nix
Date: Wed, 16 Mar 2022 14:29:29 +0000
Message-ID: <164439.patch.71924584a708@nixpkgs.nixlore.dev>
In-Reply-To: <164439@nixpkgs.nixlore.dev>
References: <164439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164439/commits/71924584a7086da2596d1ad1a4bbb7316a66163c
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/melt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/melt/default.nix b/pkgs/tools/security/melt/default.nix
index 9f11d8f65688..846b70b87538 100644
--- a/pkgs/tools/security/melt/default.nix
+++ b/pkgs/tools/security/melt/default.nix
@@ -13,8 +13,6 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-1f3QBbWaTiplEp/4ihds1PwrEnoq/81TzlT46TufGFs=";
 
-  doCheck = true;
-
   ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
 
   meta = with lib; {
