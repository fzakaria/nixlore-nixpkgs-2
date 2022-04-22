From: "inty" <interruptinuse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rawtherapee: Add note about removing the patch in 5.9
Date: Fri, 22 Apr 2022 08:39:16 +0000
Message-ID: <169732.patch.3b0f9301bbca@nixpkgs.nixlore.dev>
In-Reply-To: <169732@nixpkgs.nixlore.dev>
References: <169732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169732/commits/3b0f9301bbca58b78336c4a604cbf3fd79297d65
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/rawtherapee/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index 000d92f3b052..494180fdb598 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
 
+  # This patch is upstream; remove it in 5.9.
   patches = [ ./fix-6324.patch ];
 
   buildInputs = [
