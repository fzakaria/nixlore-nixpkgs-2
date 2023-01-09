From: "nachoslover813260" <115492109+nachoslover813260@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/plasma5: add ark as an optional package instead
Date: Mon, 09 Jan 2023 04:05:59 +0000
Message-ID: <209821.patch.b80523326a30@nixpkgs.nixlore.dev>
In-Reply-To: <209821@nixpkgs.nixlore.dev>
References: <209821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209821/commits/b80523326a30f13834975c8c0cef88ecb2a9dda5
X-GitHub-Login: nachoslover813260
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index bfb2b5208edd..630025f456b2 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -505,7 +505,6 @@ in
             spectacle
             systemsettings
 
-            ark
             dolphin
             dolphin-plugins
             ffmpegthumbs
@@ -513,6 +512,7 @@ in
             kio-extras
           ];
           optionalPackages = [
+            ark
             elisa
             gwenview
             okular
