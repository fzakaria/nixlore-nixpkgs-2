From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadd-notification-center: 2.0.4 -> 2.1.1
Date: Wed, 23 Aug 2023 11:07:13 +0000
Message-ID: <250958.patch.d33dbb7e3302@nixpkgs.nixlore.dev>
In-Reply-To: <250958@nixpkgs.nixlore.dev>
References: <250958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250958/commits/d33dbb7e330249d8523554bc759e48f0b0f9304f
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/deadd-notification-center/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
index 39630f12c0f6c..44c36281fadd9 100644
--- a/pkgs/applications/misc/deadd-notification-center/default.nix
+++ b/pkgs/applications/misc/deadd-notification-center/default.nix
@@ -17,13 +17,13 @@ let
   '';
 in mkDerivation rec {
   pname = "deadd-notification-center";
-  version = "2.0.4";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "phuhl";
     repo = "linux_notification_center";
     rev = version;
-    hash = "sha256-ascg31HsHeXKhvMNntiRLuZ4+T2+fokfDhZ3c8N/Gzg=";
+    hash = "sha256-VU9NaQVS0n8hFRjWMvCMkaF5mZ4hpnluV31+/SAK7tU=";
   };
 
   isLibrary = false;
