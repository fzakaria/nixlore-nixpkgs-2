From: "igorzolnerkevic" <igor.z.mail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update to the 1.6 version
Date: Fri, 27 May 2022 21:11:42 +0000
Message-ID: <175007.patch.4bc646932ba9@nixpkgs.nixlore.dev>
In-Reply-To: <175007@nixpkgs.nixlore.dev>
References: <175007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175007/commits/4bc646932ba98b36e9ce04fca5ee0c9a16a3281c
X-GitHub-Login: igorzolnerkevic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/finance/irpf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
index 2c821b73ba78..398759b679b1 100644
--- a/pkgs/applications/finance/irpf/default.nix
+++ b/pkgs/applications/finance/irpf/default.nix
@@ -11,7 +11,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "irpf";
-  version = "2022-1.5";
+  version = "2022-1.6";
 
   src = let
     year = lib.head (lib.splitVersion version);
