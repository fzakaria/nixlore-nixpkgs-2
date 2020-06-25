From: "Conrad Mearns" <conradmearns@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] obsidian: fix license to use Obsidian EULA
Date: Thu, 25 Jun 2020 00:56:55 +0000
Message-ID: <91454.patch.16c918438d2f@nixpkgs.nixlore.dev>
In-Reply-To: <91454@nixpkgs.nixlore.dev>
References: <91454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91454/commits/16c918438d2fe1c732dfeb0d7fd4f77a33904b04
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 76e4e9b2b336..747c3fb5a0b2 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -22,7 +22,7 @@ appimageTools.wrapType2 rec {
   meta = with lib; {
     description = "Obsidian is a powerful knowledge base that works on top of a local folder of plain text Markdown files.";
     homepage = "https://obsidian.md";
-    license = licenses.mit;
+    license = licenses.obsidian;
     maintainers = with maintainers; [ conradmearns ];
     platforms = [ "x86_64-linux" ];
   };
