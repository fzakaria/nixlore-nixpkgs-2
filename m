From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: set 'meta.mainProgram'
Date: Sun, 19 Mar 2023 21:37:19 +0000
Message-ID: <222089.patch.ece5c1eeb788@nixpkgs.nixlore.dev>
In-Reply-To: <222089@nixpkgs.nixlore.dev>
References: <222089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222089/commits/ece5c1eeb788dbf50c5cc8bae58c48db8fc8c461
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/status-rust.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
index 616045127d26..52e6f7667a73 100644
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ b/pkgs/applications/window-managers/i3/status-rust.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage rec {
     description = "Very resource-friendly and feature-rich replacement for i3status";
     homepage = "https://github.com/greshake/i3status-rust";
     license = licenses.gpl3Only;
+    mainProgram = "i3status-rs";
     maintainers = with maintainers; [ backuitist globin ];
     platforms = platforms.linux;
   };
