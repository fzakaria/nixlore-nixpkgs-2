From: "AsciiMoth" <silkmoth@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkg description
Date: Sun, 11 Dec 2022 18:06:13 +0000
Message-ID: <205657.patch.b1dc695cbfd6@nixpkgs.nixlore.dev>
In-Reply-To: <205657@nixpkgs.nixlore.dev>
References: <205657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205657/commits/b1dc695cbfd6c8c4d17bae8124aaab81c5fc14d1
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Bantyev <balsoft@balsoft.ru>
---
 pkgs/tools/networking/meshnamed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/meshnamed/default.nix b/pkgs/tools/networking/meshnamed/default.nix
index a5b7f2c4b51e..00f211efd928 100644
--- a/pkgs/tools/networking/meshnamed/default.nix
+++ b/pkgs/tools/networking/meshnamed/default.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
   ldflags = [ "-s" "-w" ];
 
   meta = with lib; {
-    description = "Doomsday DNS";
+    description = "A universal naming system for all IPv6-based mesh networks, including CJDNS and Yggdrasil";
     homepage = "https://github.com/zhoreeq/meshname";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ DomesticMoth ];
