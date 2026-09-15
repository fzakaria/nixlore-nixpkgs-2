From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particl-core: 23.2.10.0 -> 23.2.13.1
Date: Tue, 15 Sep 2026 14:22:38 +0000
Message-ID: <563596.patch.e6c419494668@nixpkgs.nixlore.dev>
In-Reply-To: <563596@nixpkgs.nixlore.dev>
References: <563596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563596/commits/e6c41949466892618359410b87be46f6f62387e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/particl-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/particl-core/package.nix b/pkgs/by-name/pa/particl-core/package.nix
index 03ec5e82a981..b8cc0bc86c68 100644
--- a/pkgs/by-name/pa/particl-core/package.nix
+++ b/pkgs/by-name/pa/particl-core/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "particl-core";
-  version = "23.2.10.0";
+  version = "23.2.13.1";
 
   src = fetchFromGitHub {
     owner = "particl";
     repo = "particl-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Iq/JOz4EIgcGS5bsGxau0IWuFFv46mlAMWTRIHvYyng=";
+    hash = "sha256-slMiHNO6bAV6VyH+s8cCL0lL46Nkcq+jzMF8OoIsVaY=";
   };
 
   nativeBuildInputs = [
