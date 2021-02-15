From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deadd-notification-center: 1.7.3 -> 2021-03-10
Date: Mon, 15 Feb 2021 18:45:27 +0000
Message-ID: <113222.patch.e27a6e16cf4b@nixpkgs.nixlore.dev>
In-Reply-To: <113222@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222/commits/e27a6e16cf4bc3e2573ce1521193413539f4bea4
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/deadd-notification-center/default.nix             | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
index 35627b28d154..0f87fe82d56e 100644
--- a/pkgs/applications/misc/deadd-notification-center/default.nix
+++ b/pkgs/applications/misc/deadd-notification-center/default.nix
@@ -10,16 +10,15 @@
 }:
 stdenv.mkDerivation rec {
   pname = "deadd-notification-center";
-  version = "1.7.3";
+  version = "2021-03-10";
 
   src = fetchFromGitHub {
     owner = "phuhl";
     repo = "linux_notification_center";
-    rev = version;
-    sha256 = "QaOLrtlhQyhMOirk6JO1yMGRrgycHmF9FAdKNbN2TRk=";
+    rev = "640ce0f";
+    sha256 = "12ldr8vppylr90849g3mpjphmnr4lp0vsdkj01a5f4bv4ksx35fm";
   };
 
-  dontUnpack = true;
 
   nativeBuildInputs = [
     autoPatchelfHook
