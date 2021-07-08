From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/51] cedille: set no hydra platforms
Date: Thu, 08 Jul 2021 05:32:01 +0000
Message-ID: <129606.patch.299082636c59@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606/commits/299082636c5909177456bc7b9a3703e39550d3c2
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cedille/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/logic/cedille/default.nix b/pkgs/applications/science/logic/cedille/default.nix
index 0605873fec14..611bbbe979f8 100644
--- a/pkgs/applications/science/logic/cedille/default.nix
+++ b/pkgs/applications/science/logic/cedille/default.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation rec {
     # Broken due to Agda update.  See
     # https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881107449.
     broken = true;
+    hydraPlatforms = platforms.none;
   };
 }
