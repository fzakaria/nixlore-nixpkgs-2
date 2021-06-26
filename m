From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] Update pkgs/applications/networking/aws-client-vpn/default.nix
Date: Sat, 26 Jun 2021 23:34:04 +0000
Message-ID: <128262.patch.d0030766b751@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/d0030766b7515e6afd7df7e06e91674f802e5d00
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Kovnatsky <75213+ivankovnatsky@users.noreply.github.com>
---
 pkgs/applications/networking/aws-client-vpn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index b98e99126b5a..71e1ba0ed4d9 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://docs.aws.amazon.com/vpn/latest/clientvpn-user/client-vpn-user-what-is.html";
-    description = "Managed client-based VPN service";
+    description = "AWS Client VPN";
     license = licenses.unfree;
     platforms = platforms.linux;
     maintainers = with maintainers; [ mcwitt ];
