From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] xfce.xfce4-panel: 4.18.1 -> 4.18.2
Date: Wed, 15 Mar 2023 07:41:11 +0000
Message-ID: <221278.patch.291f20b5cb43@nixpkgs.nixlore.dev>
In-Reply-To: <221278@nixpkgs.nixlore.dev>
References: <221278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221278/commits/291f20b5cb436f5ed9222637b2bbbca6246ca4cd
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-panel/-/compare/xfce4-panel-4.18.1...xfce4-panel-4.18.2
---
 pkgs/desktops/xfce/core/xfce4-panel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
index 155e3124207c..c5489cc88022 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
@@ -16,9 +16,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-panel";
-  version = "4.18.1";
+  version = "4.18.2";
 
-  sha256 = "sha256-5GJO8buOTnRGnm3+kesrZjTprCY1qiyookpW6dzI2AE=";
+  sha256 = "sha256-kqc+5pClmAPEkyNWKj4uPgwFFKBDWrwFHqRDWjYrwa4=";
 
   nativeBuildInputs = [
     gobject-introspection
