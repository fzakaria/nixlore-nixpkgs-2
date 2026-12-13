From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-cts: 1.4.7.1 -> 1.4.7.2
Date: Sun, 13 Dec 2026 11:40:26 +0000
Message-ID: <601809.patch.cf2bc79825ee@nixpkgs.nixlore.dev>
In-Reply-To: <601809@nixpkgs.nixlore.dev>
References: <601809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601809/commits/cf2bc79825eed68bc3080238dd76ef9d6a18611e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-cts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-cts/package.nix b/pkgs/by-name/vu/vulkan-cts/package.nix
index 9f56675289fc..721ec456cd79 100644
--- a/pkgs/by-name/vu/vulkan-cts/package.nix
+++ b/pkgs/by-name/vu/vulkan-cts/package.nix
@@ -53,13 +53,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-cts";
-  version = "1.4.7.1";
+  version = "1.4.7.2";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "VK-GL-CTS";
     rev = "vulkan-cts-${finalAttrs.version}";
-    hash = "sha256-OXGJBHF5H8HDRdnTy6JYT1Ge7K1mRsUM0asi19WJmc8=";
+    hash = "sha256-Csp0nVDU6ddOSJ1L2X0k4P6xKqgjrGdNSpI7BCNulxM=";
   };
 
   prePatch = ''
