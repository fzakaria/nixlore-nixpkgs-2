From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: 2.11.10 -> 2.11.12
Date: Sun, 13 Dec 2026 03:35:05 +0000
Message-ID: <601659.patch.9e6070d4d8ef@nixpkgs.nixlore.dev>
In-Reply-To: <601659@nixpkgs.nixlore.dev>
References: <601659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601659/commits/9e6070d4d8effdb71139b6ebede38fc6e181dab3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/muffet/package.nix b/pkgs/by-name/mu/muffet/package.nix
index d8c39d9419d4..3b5a6cbd4daf 100644
--- a/pkgs/by-name/mu/muffet/package.nix
+++ b/pkgs/by-name/mu/muffet/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "muffet";
-  version = "2.11.10";
+  version = "2.11.12";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "muffet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DsOEPFfNLb6q5tKINmjO4uJb//i3RbcMIci3xOizky0=";
+    hash = "sha256-rTi5AEwihLzkmXRY2iN45+XkgpurFKZ6MDBuYoY9zqA=";
   };
 
-  vendorHash = "sha256-c8EOQpi+b+/ywSlq+KlV/yylPY0eLTLnoRYhLssHiaw=";
+  vendorHash = "sha256-X2GWUn8zBcq0yQ6EpTVYXqAU/9jOkqICEJxgeAJMgik=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
