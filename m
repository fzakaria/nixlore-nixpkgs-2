From: "Thomas Tuegel" <thomas.tuegel@runtimeverification.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/59] opentoonz: pin to qt514
Date: Sat, 05 Sep 2020 16:50:49 +0000
Message-ID: <97242.patch.8d52422167d0@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242/commits/8d52422167d000102c590435d48b6ec5ef423fcd
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dfe1e265570..b05d604daa95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22292,7 +22292,7 @@ in
 
   opentimestamps-client = python3Packages.callPackage ../tools/misc/opentimestamps-client {};
 
-  opentoonz = (qt5.overrideScope' (_: _: {
+  opentoonz = (qt514.overrideScope' (_: _: {
     libtiff = callPackage ../applications/graphics/opentoonz/libtiff.nix { };
   })).callPackage ../applications/graphics/opentoonz { };
 
