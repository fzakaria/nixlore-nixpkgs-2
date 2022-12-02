From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.google-apitools: init at 0.5.32
Date: Fri, 02 Dec 2022 16:22:13 +0000
Message-ID: <204139.patch.617fb1977816@nixpkgs.nixlore.dev>
In-Reply-To: <204139@nixpkgs.nixlore.dev>
References: <204139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204139/commits/617fb1977816d054977b8fab56c6b945ae9e48ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c98d2b60f0e1..6867cab1cbf5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4054,8 +4054,6 @@ self: super: with self; {
     inherit (pkgs.buildPackages) meson;
   };
 
-##  gsutil = callPackage ../development/python-modules/gsutil { };
-
   gtfs-realtime-bindings = callPackage ../development/python-modules/gtfs-realtime-bindings { };
 
   gtimelog = callPackage ../development/python-modules/gtimelog { };
