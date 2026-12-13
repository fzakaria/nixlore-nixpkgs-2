From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h5v: 0.15.0 -> 0.17.0
Date: Sun, 13 Dec 2026 20:38:11 +0000
Message-ID: <602012.patch.f2ac6f39ce9d@nixpkgs.nixlore.dev>
In-Reply-To: <602012@nixpkgs.nixlore.dev>
References: <602012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602012/commits/f2ac6f39ce9d017264a45f04bdbffeae5156b203
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h5/h5v/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h5/h5v/package.nix b/pkgs/by-name/h5/h5v/package.nix
index e74027986362..5e0656d859ec 100644
--- a/pkgs/by-name/h5/h5v/package.nix
+++ b/pkgs/by-name/h5/h5v/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "h5v";
-  version = "0.15.0";
+  version = "0.17.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DanielHauge";
     repo = "h5v";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xDhZG07y/InXazGmQ/FpbQJZxozOWM0DeHg4VvVM+hc=";
+    hash = "sha256-TF+1nRIuEUipS4UXUaYxM6cHpf3OUSWrWSg6vpT+AKI=";
   };
 
-  cargoHash = "sha256-bmQhF5pfwkIvKxmXNmIqEMP9F0DMpvtf95aIe6U3BK8=";
+  cargoHash = "sha256-yj20mELeT20KTiwoD1aiXAHRUgb9kQu2XtFcEvaDzcU=";
 
   postPatch = ''
     substituteInPlace Cargo.toml macros/Cargo.toml \
