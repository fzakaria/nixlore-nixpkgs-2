From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] carla: add aarch64 to bad platforms
Date: Sun, 28 Mar 2021 12:19:12 +0000
Message-ID: <117880.patch.aa3346e16441@nixpkgs.nixlore.dev>
In-Reply-To: <117880@nixpkgs.nixlore.dev>
References: <117880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117880/commits/aa3346e1644137f476d34f9677a140666832bc19
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/carla/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 4b2ad33998ba..7f543cba6172 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -86,5 +86,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = [ maintainers.minijackson ];
     platforms = platforms.linux;
+    badPlatforms = [ platforms.aarch64 ];
   };
 }
