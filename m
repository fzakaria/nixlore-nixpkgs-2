From: "x0ba" <x0ba@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added t-smart-tmux-session-manager
Date: Fri, 04 Aug 2023 22:48:27 +0000
Message-ID: <247242.patch.ba3530472ac1@nixpkgs.nixlore.dev>
In-Reply-To: <247242@nixpkgs.nixlore.dev>
References: <247242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247242/commits/ba3530472ac13081fb12da1c96cbba92a481924c
X-GitHub-Login: x0ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index f34fbb62cc98..a59ae0784ecc 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -578,6 +578,17 @@ in rec {
     };
   };
 
+  t-smart-tmux-session-manager = mkTmuxPlugin {
+    pluginName = "t-smart-tmux-session-manager";
+    version = "2023-08-04";
+    src = fetchFromGitHub {
+      owner = "joshmedeski";
+      repo = "t-smart-tmux-session-manager";
+      rev = "8c887534d0f59cdde2aef873052d59efacdb7b2a";
+      sha256 = "sha256-PGemYYjyWbHmNvEflK51PdY8oKI/1DZMU5OBjKH9DLw=";
+    };
+  };
+
   tilish = mkTmuxPlugin {
     pluginName = "tilish";
     version = "2020-08-12";
