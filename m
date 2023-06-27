From: "Mohamed A. Elmeligy" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] use xfce-polkit as the default polkit for xfce
Date: Tue, 27 Jun 2023 12:17:08 +0000
Message-ID: <240110.patch.6789eadb0f9d@nixpkgs.nixlore.dev>
In-Reply-To: <240110@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110/commits/6789eadb0f9dd9377adfc81332d23cc1f5390f4e
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/xfce.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index eee1f63ebdcc..285f67b3054f 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -86,7 +86,7 @@ in
       shared-mime-info # for update-mime-database
 
       # For a polkit authentication agent
-      polkit_gnome
+      xfce-polkit
 
       # Needed by Xfce's xinitrc script
       xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
