From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] denaro: Add gdk-pixpuf to runtimeInputs
Date: Wed, 23 Aug 2023 02:32:17 +0000
Message-ID: <250883.patch.04c2df21d7c3@nixpkgs.nixlore.dev>
In-Reply-To: <250883@nixpkgs.nixlore.dev>
References: <250883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250883/commits/04c2df21d7c3e0ee3212ea49491a4d2e71f7f358
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested-by: Chuang Zhu <git@chuang.cz>
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/finance/denaro/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/finance/denaro/default.nix b/pkgs/applications/finance/denaro/default.nix
index af0b4bd1546c3..7d8a3e596f50d 100644
--- a/pkgs/applications/finance/denaro/default.nix
+++ b/pkgs/applications/finance/denaro/default.nix
@@ -54,6 +54,7 @@ buildDotnetModule rec {
     gtk4
     libadwaita
     glib # Fixes "Could not retrieve parent type - is the typeid valid?"
+    gdk-pixpub
   ];
 
   passthru.updateScript = ./update.sh;
