From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] qimgv: add dependency wayland TODO rebase: fixup to 5f7fb21
Date: Sat, 16 Oct 2021 14:45:08 +0000
Message-ID: <141883.patch.8ede43015db0@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/8ede43015db077d8f183d8f42a39177b33f844a2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qimgv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
index b70a65e8149e..d0eef0c37774 100644
--- a/pkgs/applications/graphics/qimgv/default.nix
+++ b/pkgs/applications/graphics/qimgv/default.nix
@@ -11,6 +11,7 @@
 , opencv4
 , qtbase
 , libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+, qtwayland
 , qt5compat
 , qtimageformats
 , qtsvg
@@ -39,6 +40,7 @@ mkDerivation rec {
     opencv4
     qtbase
     libglvnd libxkbcommon vulkan-headers
+    qtwayland
     qt5compat
     qtimageformats
     qtsvg
