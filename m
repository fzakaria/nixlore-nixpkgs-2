From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qtile: add myself as maintainer
Date: Tue, 28 Mar 2023 00:54:14 +0000
Message-ID: <223464.patch.ae00d831bb96@nixpkgs.nixlore.dev>
In-Reply-To: <223464@nixpkgs.nixlore.dev>
References: <223464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223464/commits/ae00d831bb96bd132103a35c59bdc7a613a10113
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit edc62383e460f56f1050d65d20d578b8dca631b2)
---
 pkgs/applications/window-managers/qtile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 71c7a63671c6..bfe88ed694c3 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -83,7 +83,7 @@ let
       license = licenses.mit;
       description = "A small, flexible, scriptable tiling window manager written in Python";
       platforms = platforms.linux;
-      maintainers = with maintainers; [ kamilchm ];
+      maintainers = with maintainers; [ kamilchm arjan-s ];
     };
   };
 in
