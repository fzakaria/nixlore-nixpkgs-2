From: "Tebowy Seba" <3144357+tebowy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] armcord: bump pkg ver
Date: Fri, 07 Apr 2023 09:00:38 +0000
Message-ID: <225132.patch.8e73a2f84154@nixpkgs.nixlore.dev>
In-Reply-To: <225132@nixpkgs.nixlore.dev>
References: <225132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225132/commits/8e73a2f84154aa531a84388819ca851c1cb9f504
X-GitHub-Login: tebowy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/armcord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
index 8880301c4d54..34e2dd292822 100644
--- a/pkgs/applications/networking/instant-messengers/armcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/armcord/default.nix
@@ -39,7 +39,7 @@
 
 stdenv.mkDerivation rec {
   pname = "armcord";
-  version = "3.1.6";
+  version = "3.1.7";
 
   src =
     let
