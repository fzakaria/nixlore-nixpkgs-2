From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! ungoogled-chromium: 106.0.5249.119 -> 107.0.5304.68
Date: Thu, 27 Oct 2022 22:05:37 +0000
Message-ID: <198157.patch.69bc31664dc6@nixpkgs.nixlore.dev>
In-Reply-To: <198157@nixpkgs.nixlore.dev>
References: <198157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198157/commits/69bc31664dc64bc8595dd16b6378e1a2fdb1b7fc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f9c609e1918e360e5dc2da21151240575a531bd)
---
 pkgs/applications/networking/browsers/chromium/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index c7078cdb28af..9c9d4c8408ab 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -293,7 +293,6 @@ let
       rtc_use_pipewire = true;
       # Disable PGO because the profile data requires a newer compiler version (LLVM 14 isn't sufficient):
       chrome_pgo_phase = 0;
-    } // optionalAttrs (chromiumVersionAtLeast "107") {
       clang_base_path = "${llvmPackages.clang}";
       use_qt = false;
       use_system_libwayland_server = true;
