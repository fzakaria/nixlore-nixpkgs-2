From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-tools: allow building by adhering to the correct gentoo distfiles mirror layout
Date: Thu, 05 Oct 2023 15:40:23 +0000
Message-ID: <259203.patch.841bb1f574fa@nixpkgs.nixlore.dev>
In-Reply-To: <259203@nixpkgs.nixlore.dev>
References: <259203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259203/commits/841bb1f574faf36ef18586d750e5eb723e1f772a
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/net-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
index 9630b5c0c7a1..82073f4ce052 100644
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ b/pkgs/os-specific/linux/net-tools/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "2.10";
 
   src = fetchurl {
-    url = "mirror://gentoo/distfiles/${pname}-${version}.tar.xz";
+    url = "mirror://gentoo/distfiles/e8/${pname}-${version}.tar.xz";
     sha256 = "sha256-smJDWlJB6Jv6UcPKvVEzdTlS96e3uT8y4Iy52W9YDWk=";
   };
 
