From: "David Flatz" <david@upcs.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidStudioPackages.canary: 2023.2.1.1 -> 2023.2.1.14
Date: Mon, 02 Oct 2023 08:16:44 +0000
Message-ID: <258549.patch.4e2ca40223fc@nixpkgs.nixlore.dev>
In-Reply-To: <258549@nixpkgs.nixlore.dev>
References: <258549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258549/commits/4e2ca40223fca2a48121d40173be84c99266df7d
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://developer.android.com/studio/releases/fixed-bugs/studio/2023.2.1#android-studio-iguana-%7C-2023.2.1-canary-14
---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index f9c2c18900ce..ec5bc924f0ca 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -18,8 +18,8 @@ let
     sha256Hash = "sha256-jOqTAHYAk8j9+Ir01TLBsp20u7/iBKV8T/joZLITDs4=";
   };
   latestVersion = {
-    version = "2023.2.1.1"; # Android Studio Iguana (2023.2.1) Canary 1
-    sha256Hash = "sha256-7ub9GkJd9J37nG2drXOuU7r4w/gI+m9nlWANqIk2ddk=";
+    version = "2023.2.1.14"; # "Android Studio Iguana | 2023.2.1 Canary 14"
+    sha256Hash = "sha256-8szERftch1JWJ66BclJBq5DZcH1Xf1cyVj08WknLoS8=";
   };
 in {
   # Attributes are named by their corresponding release channels
