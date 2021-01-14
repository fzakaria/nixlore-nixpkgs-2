From: "Francois Joulaud" <francois.joulaud@radiofrance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo: 2.11.8 -> 2.12.4
Date: Thu, 14 Jan 2021 14:29:35 +0000
Message-ID: <109365.patch.183c8aa82180@nixpkgs.nixlore.dev>
In-Reply-To: <109365@nixpkgs.nixlore.dev>
References: <109365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109365/commits/183c8aa82180e0b03c98d423f6aacbea830a5740
X-GitHub-Login: joulaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cf. https://github.com/argoproj/argo/releases/tag/v2.12.4
---
 pkgs/applications/networking/cluster/argo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/argo/default.nix b/pkgs/applications/networking/cluster/argo/default.nix
index 4009bf96cd4f..e4b9e8c2f1b6 100644
--- a/pkgs/applications/networking/cluster/argo/default.nix
+++ b/pkgs/applications/networking/cluster/argo/default.nix
@@ -19,16 +19,16 @@ let
 in
 buildGoModule rec {
   pname = "argo";
-  version = "2.11.8";
+  version = "2.12.4";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo";
     rev = "v${version}";
-    sha256 = "19nkkj69506759qjfrz6d7j57z8rqjslgfrdrkx01ri68cil4mfh";
+    sha256 = "04r3y71l9849wlhpzzcg2wcqnqdp5nnnhy4s205rp9xswa3mw0k3";
   };
 
-  vendorSha256 = "1ca0ssvbi4vrsn9ljc783hnh9bmf5p8nr1lz5wm8g3gbrrrf1ray";
+  vendorSha256 = "0m24wi91638zyrp7mpri4862dbx1p0glscjd0hdy0xb56vcr3i09";
 
   doCheck = false;
 
