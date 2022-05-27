From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidStudioPackages.canary: 2021.3.1.9 -> 2022.1.1.2
Date: Fri, 27 May 2022 17:11:04 +0000
Message-ID: <174974.patch.00ea3b239f44@nixpkgs.nixlore.dev>
In-Reply-To: <174974@nixpkgs.nixlore.dev>
References: <174974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174974/commits/00ea3b239f44aab5cca36bbd142c797bdff72253
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 0dae8c52e7a5..3e28c81167d8 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -18,8 +18,8 @@ let
     sha256Hash = "04d0vjw3icc60h1w58i71dicf905g17syz43sqbw6nd2ck5k139s";
   };
   latestVersion = { # canary & dev
-    version = "2021.3.1.9"; # "Android Studio Dolphin (2021.3.1) Canary 9"
-    sha256Hash = "0nx26xwy67mnbkz37m3nw354siv152sa6zx94pxrvbnxxgppigfb";
+    version = "2022.1.1.2"; # "Android Studio Electric Eel (2022.2.1) Canary 2"
+    sha256Hash = "061s6dypsbfzfckg7ph8ibv38jq5fxmpql8w68v9aan0x228sgmm";
   };
 in {
   # Attributes are named by their corresponding release channels
