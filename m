From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixos/plasma5: Add maliit-keyboard to plasma mobile session
Date: Sat, 01 May 2021 01:47:06 +0000
Message-ID: <121345.patch.13a03fb289a5@nixpkgs.nixlore.dev>
In-Reply-To: <121345@nixpkgs.nixlore.dev>
References: <121345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121345/commits/13a03fb289a5a83a0d042de51fefe27ee35a9ac1
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index e47129898eb7..37471bb23b67 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -493,6 +493,8 @@ in
         [
           plasma-phone-components
           plasma-nano
+          pkgs.maliit-framework
+          pkgs.maliit-keyboard
         ];
 
       # The following services are needed or the UI is broken.
