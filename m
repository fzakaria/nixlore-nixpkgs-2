From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certgraph: 0.1.3 -> 0.2.0
Date: Sun, 13 Dec 2026 06:38:00 +0000
Message-ID: <601713.patch.1913762b1160@nixpkgs.nixlore.dev>
In-Reply-To: <601713@nixpkgs.nixlore.dev>
References: <601713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601713/commits/1913762b11605ace99995c32ab5db493aa9eb1c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certgraph/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certgraph/package.nix b/pkgs/by-name/ce/certgraph/package.nix
index 0cf2e005c5d3..e3e46877139b 100644
--- a/pkgs/by-name/ce/certgraph/package.nix
+++ b/pkgs/by-name/ce/certgraph/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "certgraph";
-  version = "0.1.3";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "lanrat";
     repo = "certgraph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-76OqwLGg+ZMLvY281XvRTSpOq6iLPAnLRjDs/Xee2hQ=";
+    hash = "sha256-yDiy8CqrKNd6Qwo3GscDyZtXrw8nzue6PI8DD0UNO1g=";
   };
 
-  vendorHash = "sha256-AvwoQffkiaK3QsV5UXO0EwFM/Y3DxVMp0brKiFD+N7I=";
+  vendorHash = "sha256-LeZ7Zfm8agfH6IAa26v/C+EcPzcS2bzajv5eH2eMOeY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
