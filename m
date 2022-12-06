From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: build iso_minimal_new_kernel for stable
Date: Tue, 06 Dec 2022 12:20:29 +0000
Message-ID: <204773.patch.b95d5087d7a9@nixpkgs.nixlore.dev>
In-Reply-To: <204773@nixpkgs.nixlore.dev>
References: <204773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204773/commits/b95d5087d7a965c3e086c88a1d97625a0b592725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 337b5192776f..f5375731f90c 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -49,6 +49,7 @@ in rec {
         [ "nixos.channel" ]
         (onFullSupported "nixos.dummy")
         (onAllSupported "nixos.iso_minimal")
+        (onAllSupported "nixos.iso_minimal_new_kernel")
         (onSystems ["x86_64-linux" "aarch64-linux"] "nixos.amazonImage")
         (onFullSupported "nixos.iso_plasma5")
         (onFullSupported "nixos.iso_gnome")
