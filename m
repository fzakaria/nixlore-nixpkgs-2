From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gtkd: remove the dev output to resolve cycle dependency
Date: Sat, 30 Oct 2021 23:30:02 +0000
Message-ID: <143912.patch.945365017ae5@nixpkgs.nixlore.dev>
In-Reply-To: <143912@nixpkgs.nixlore.dev>
References: <143912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143912/commits/945365017ae592a63c23685e5257893b6963d138
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtkd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
index 8666a531f16b..d773434b8323 100644
--- a/pkgs/development/libraries/gtkd/default.nix
+++ b/pkgs/development/libraries/gtkd/default.nix
@@ -7,8 +7,6 @@ in stdenv.mkDerivation rec {
   pname = "gtkd";
   version = "3.10.0";
 
-  outputs = [ "out" "dev" ];
-
   src = fetchzip {
     url = "https://gtkd.org/Downloads/sources/GtkD-${version}.zip";
     sha256 = "DEKVDexGyg/T3SdnnvRjaHq1LbDo8ekNslxKROpMCCE=";
