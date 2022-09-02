From: "Jacob Birkett" <spikespaz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix missing meta.mainProgram in swaylock-effects
Date: Fri, 02 Sep 2022 12:25:18 +0000
Message-ID: <189452.patch.fb9016c14ac5@nixpkgs.nixlore.dev>
In-Reply-To: <189452@nixpkgs.nixlore.dev>
References: <189452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189452/commits/fb9016c14ac5eca4f817345d762097fa69eb47d1
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/lock-effects.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
index 6f1f337d23ee..b3bb8f772f7a 100644
--- a/pkgs/applications/window-managers/sway/lock-effects.nix
+++ b/pkgs/applications/window-managers/sway/lock-effects.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
     longDescription = ''
       Swaylock, with fancy effects
     '';
+    mainProgram = "swaylock";
     inherit (src.meta) homepage;
     license = licenses.mit;
     platforms = platforms.linux;
