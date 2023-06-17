From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pixelfed: remove outdated dist note
Date: Sat, 17 Jun 2023 17:26:26 +0000
Message-ID: <238307.patch.806a00221597@nixpkgs.nixlore.dev>
In-Reply-To: <238307@nixpkgs.nixlore.dev>
References: <238307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238307/commits/806a00221597ef48bc3cc52e28a89c7fc7406c94
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/pixelfed/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/web-apps/pixelfed/default.nix b/pkgs/servers/web-apps/pixelfed/default.nix
index acf15e4ca83d..5b0da39f23db 100644
--- a/pkgs/servers/web-apps/pixelfed/default.nix
+++ b/pkgs/servers/web-apps/pixelfed/default.nix
@@ -30,7 +30,6 @@ in package.override rec {
   pname = "pixelfed";
   version = "0.11.8";
 
-  # GitHub distribution does not include vendored files
   src = fetchFromGitHub {
     owner = "pixelfed";
     repo = pname;
