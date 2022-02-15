From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lens: rework expression to reduce diff of next commits
Date: Tue, 15 Feb 2022 11:19:09 +0000
Message-ID: <160140.patch.b484d778c003@nixpkgs.nixlore.dev>
In-Reply-To: <160140@nixpkgs.nixlore.dev>
References: <160140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160140/commits/b484d778c0039c85e426e277da16fac466ed53bc
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/applications/networking/cluster/lens/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
index 66c507312c26..ca066992096e 100644
--- a/pkgs/applications/networking/cluster/lens/default.nix
+++ b/pkgs/applications/networking/cluster/lens/default.nix
@@ -1,4 +1,10 @@
-{ lib, fetchurl, appimageTools, wrapGAppsHook, gsettings-desktop-schemas, gtk3 }:
+{ lib
+, fetchurl
+, appimageTools
+, wrapGAppsHook
+, gsettings-desktop-schemas
+, gtk3
+}:
 
 let
   pname = "lens";
