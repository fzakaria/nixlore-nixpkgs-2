From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] colima: set `CGO_ENABLED = 1` to make VPN connections work
Date: Wed, 29 Jun 2022 06:23:13 +0000
Message-ID: <179522.patch.fe6fd9eb6aa3@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/fe6fd9eb6aa3c11018505c662a61fdf1f2f09885
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/abiosoft/colima/issues/358
---
 pkgs/applications/virtualization/colima/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index ffe8aa9572dd..c93c93db3c28 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
 
   vendorSha256 = "jDzDwK7qA9lKP8CfkKzfooPDrHuHI4OpiLXmX9vOpOg=";
 
-  CGO_ENABLED = 0;
+  CGO_ENABLED = 1;
 
   ldflags = [
     "-s"
