From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/gof5/default.nix
Date: Wed, 20 Apr 2022 10:26:25 +0000
Message-ID: <169422.patch.9dba3bd02551@nixpkgs.nixlore.dev>
In-Reply-To: <169422@nixpkgs.nixlore.dev>
References: <169422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169422/commits/9dba3bd02551ff4936e5ecf129200473fd49d5dd
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gof5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/gof5/default.nix b/pkgs/tools/networking/gof5/default.nix
index 547a5d9f26a7..9b437ee49ee6 100644
--- a/pkgs/tools/networking/gof5/default.nix
+++ b/pkgs/tools/networking/gof5/default.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "Open Source F5 BIG-IP VPN client for Linux, MacOS, FreeBSD and Windows";
+    description = "Open Source F5 BIG-IP VPN client";
     homepage = "https://github.com/kayrus/gof5";
     license = licenses.asl20;
     maintainers = with maintainers; [ leixb ];
