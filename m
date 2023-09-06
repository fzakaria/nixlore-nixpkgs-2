From: "Ian M. Jones" <ian@ianmjones.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: 2.5.1 -> 2.6.0
Date: Wed, 06 Sep 2023 12:18:29 +0000
Message-ID: <253622.patch.6a7215a4abde@nixpkgs.nixlore.dev>
In-Reply-To: <253622@nixpkgs.nixlore.dev>
References: <253622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253622/commits/6a7215a4abdeb80f7d5503ef28db34e4c1a6ea7f
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Wails app builder to v2.6.0

Changelog: https://github.com/wailsapp/wails/releases/tag/v2.6.0
---
 pkgs/development/tools/wails/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
index 195eae2e3546..627fe2ac2393 100644
--- a/pkgs/development/tools/wails/default.nix
+++ b/pkgs/development/tools/wails/default.nix
@@ -14,16 +14,16 @@
 
 buildGoModule rec {
   pname = "wails";
-  version = "2.5.1";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "wailsapp";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-4JTkViqJ1rmVg6JGJ+uZrIo/mh6o1VE39gYoILdFWBE=";
+    sha256 = "sha256-jY+2I4SOr6gr2MCLrBBE9H0T1sTB13kEb1OJ717kWqg=";
   } + "/v2";
 
-  vendorSha256 = "sha256-RiectpUhm24xjgfPZEMDVFSEzPtIjn7L/qC2KE2s5aw=";
+  vendorSha256 = "sha256-56LZQQzfFQTa4fo5bdZtK/VzNDBPyI9hDG4RkP38gcI=";
 
   proxyVendor = true;
 
