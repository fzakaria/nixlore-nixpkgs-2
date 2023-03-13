From: "Pavel Zolotarevskiy" <contact@flexagoon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] darktile: transfer maintainership to sogreatandpowerfull
Date: Mon, 13 Mar 2023 16:12:30 +0000
Message-ID: <221013.patch.3a9e8b3eeb02@nixpkgs.nixlore.dev>
In-Reply-To: <221013@nixpkgs.nixlore.dev>
References: <221013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221013/commits/3a9e8b3eeb02f4008cb550496a9c7dd4b3dee503
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/darktile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
index f17ee08317e2..17468b03fddf 100644
--- a/pkgs/applications/terminal-emulators/darktile/default.nix
+++ b/pkgs/applications/terminal-emulators/darktile/default.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation rec {
     downloadPage = "https://github.com/liamg/darktile/releases";
     changelog = "https://github.com/liamg/darktile/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ flexagoon ];
+    maintainers = with maintainers; [ sogreatandpowerfull ];
   };
 }
