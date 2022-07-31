From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] persistent-evdev: build with format other
Date: Sun, 31 Jul 2022 02:14:45 +0000
Message-ID: <184061.patch.caf662452d34@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061/commits/caf662452d34816e6d09225f37aa4ba2e1282d13
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/persistent-evdev/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/persistent-evdev/default.nix b/pkgs/servers/persistent-evdev/default.nix
index c666e9c8d799..97f0ea01219c 100644
--- a/pkgs/servers/persistent-evdev/default.nix
+++ b/pkgs/servers/persistent-evdev/default.nix
@@ -3,6 +3,7 @@
 buildPythonPackage rec {
   pname = "persistent-evdev";
   version = "unstable-2022-05-07";
+  format = "other";
 
   src = fetchFromGitHub {
     owner = "aiberia";
