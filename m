From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] haxePackages.openfl: init at 9.1.0
Date: Thu, 10 Mar 2022 17:34:11 +0000
Message-ID: <163583.patch.e70f940cbfea@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/e70f940cbfea7cadf988cbd79abd778385cc59fc
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index ba4709f58b30..5b21e0836401 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -163,6 +163,17 @@ in
     };
   };
 
+
+  openfl = buildHaxeLib {
+    libname = "openfl";
+    version = "9.1.0";
+    sha256 = "0ri9s8d7973d2jz6alhl5i4fx4ijh0kb27mvapq28kf02sp8kgim";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "Open Flash Library for fast 2D development";
+    };
+  };
+
   lime = buildHaxeLib rec {
     libname = "lime";
     version = "7.9.0";
