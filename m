From: "GKasparov" <60962839+GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] picom-tryone: Set fetchSubmodules to false
Date: Tue, 19 Oct 2021 05:14:15 +0000
Message-ID: <142171.patch.d28f6bb60091@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/d28f6bb600919972501a06b47195eae47761c4df
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .gitmodules is empty no need to fetch
---
 pkgs/applications/window-managers/picom-tryone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom-tryone/default.nix b/pkgs/applications/window-managers/picom-tryone/default.nix
index 0bbce5fa13c6..4502a554eda0 100644
--- a/pkgs/applications/window-managers/picom-tryone/default.nix
+++ b/pkgs/applications/window-managers/picom-tryone/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     repo = "picom";
     rev = "5e0215abab83f11628703bfd279d618bca4ce5ef";
     sha256 = "1ajv396p5421clwzm3am08gcp9nqqrwp2v92g6n0vwxqnx7c2di8";
-    fetchSubmodules = true;
+    fetchSubmodules = false;
   };
 
   nativeBuildInputs = [
