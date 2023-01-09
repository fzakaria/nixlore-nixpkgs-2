From: "nachoslover813260" <115492109+nachoslover813260@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adding Ark as a file archiver
Date: Mon, 09 Jan 2023 04:05:58 +0000
Message-ID: <209821.patch.b5763aec2d3f@nixpkgs.nixlore.dev>
In-Reply-To: <209821@nixpkgs.nixlore.dev>
References: <209821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209821/commits/b5763aec2d3f3c608a784a0ff5d13471085d8526
X-GitHub-Login: nachoslover813260
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the default plasma desktop already got dolphin-plugins adding ark for archiving would make plasma desktop more complete as well
---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 8270b64787f8..bfb2b5208edd 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -505,6 +505,7 @@ in
             spectacle
             systemsettings
 
+            ark
             dolphin
             dolphin-plugins
             ffmpegthumbs
