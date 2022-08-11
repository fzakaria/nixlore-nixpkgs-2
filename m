From: "Nipe Setiawan Harefa" <nipeharefa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update dns proxy
Date: Thu, 11 Aug 2022 03:53:02 +0000
Message-ID: <186044.patch.b2f6772497ce@nixpkgs.nixlore.dev>
In-Reply-To: <186044@nixpkgs.nixlore.dev>
References: <186044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186044/commits/b2f6772497ce11a68b72bdb2cf07bf55bccc9244
X-GitHub-Login: nipeharefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dnsproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
index c9044cb92ac4..93fde2dd1096 100644
--- a/pkgs/tools/networking/dnsproxy/default.nix
+++ b/pkgs/tools/networking/dnsproxy/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "dnsproxy";
-  version = "0.42.1";
+  version = "0.43.1";
 
   src = fetchFromGitHub {
     owner = "AdguardTeam";
