From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spice-vdagent: 0.21.0 -> 0.22.1
Date: Sun, 13 Feb 2022 20:51:51 +0000
Message-ID: <159897.patch.c36648515ee8@nixpkgs.nixlore.dev>
In-Reply-To: <159897@nixpkgs.nixlore.dev>
References: <159897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159897/commits/c36648515ee8b7831c58222e0f36c70a7b422e2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/spice-vdagent/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/spice-vdagent/default.nix b/pkgs/applications/virtualization/spice-vdagent/default.nix
index 2b27e3a7875a..34a261077b9b 100644
--- a/pkgs/applications/virtualization/spice-vdagent/default.nix
+++ b/pkgs/applications/virtualization/spice-vdagent/default.nix
@@ -3,13 +3,13 @@
  systemd}:
 stdenv.mkDerivation rec {
   pname = "spice-vdagent";
-  version = "0.21.0";
+  version = "0.22.1";
   src = fetchurl {
     url = "https://www.spice-space.org/download/releases/${pname}-${version}.tar.bz2";
-    sha256 = "0n8jlc1pv6mkry161y656b1nk9hhhminjq6nymzmmyjl7k95ymzx";
+    sha256 = "sha256-k7DRWspHYsx9N5sXmnEBFJ267WK3IRL/+ys+kLEWh6A=";
   };
 
-  # FIXME: May no longer be needed with spice-vdagent versions over 0.21.0
+  # FIXME: May no longer be needed with spice-vdagent versions over 0.22.1
   NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
   postPatch = ''
