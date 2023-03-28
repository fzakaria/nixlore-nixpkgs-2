From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dontgo403: fix typo
Date: Tue, 28 Mar 2023 05:04:51 +0000
Message-ID: <223496.patch.9b7eb1679d29@nixpkgs.nixlore.dev>
In-Reply-To: <223496@nixpkgs.nixlore.dev>
References: <223496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223496/commits/9b7eb1679d299b9ef9962e425ae488faf7618171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/dontgo403/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/dontgo403/default.nix b/pkgs/tools/security/dontgo403/default.nix
index 0663ed348cfb..00573070a31c 100644
--- a/pkgs/tools/security/dontgo403/default.nix
+++ b/pkgs/tools/security/dontgo403/default.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Tool to bypass 40X response codes";
     homepage = "https://github.com/devploit/dontgo403";
-    chnagelog = "https://github.com/devploit/dontgo403/releases/tag/${version}";
+    changelog = "https://github.com/devploit/dontgo403/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
