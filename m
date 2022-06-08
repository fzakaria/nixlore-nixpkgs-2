From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonvpn-cli: add missing dbus-python dependency
Date: Wed, 08 Jun 2022 13:50:44 +0000
Message-ID: <176905.patch.c9f9c15d3ac9@nixpkgs.nixlore.dev>
In-Reply-To: <176905@nixpkgs.nixlore.dev>
References: <176905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176905/commits/c9f9c15d3ac9d9622c99d2104c4153f3982b5050
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/protonvpn-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
index f247b5d14824..351a83ace3a8 100644
--- a/pkgs/applications/networking/protonvpn-cli/default.nix
+++ b/pkgs/applications/networking/protonvpn-cli/default.nix
@@ -5,6 +5,7 @@
 , protonvpn-nm-lib
 , pythondialog
 , dialog
+, dbus-python
 }:
 
 buildPythonApplication rec {
@@ -25,6 +26,7 @@ buildPythonApplication rec {
     protonvpn-nm-lib
     pythondialog
     dialog
+    dbus-python
   ];
 
   # Project has a dummy test
