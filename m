From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] syncyomi: update GitHub owner and repo name
Date: Sun, 13 Dec 2026 14:44:00 +0000
Message-ID: <601881.patch.fe20268704bd@nixpkgs.nixlore.dev>
In-Reply-To: <601881@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881/commits/fe20268704bd32475aa39eb30faffe7a17835356
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213144400.bUAVlRRkm4Gzg33FziFssek-tPPLjk7zwXYi46uJ1bc@z>

---
 pkgs/by-name/sy/syncyomi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
index c905ac32d4b0..1f4f2cffde9d 100644
--- a/pkgs/by-name/sy/syncyomi/package.nix
+++ b/pkgs/by-name/sy/syncyomi/package.nix
@@ -16,8 +16,8 @@ buildGoModule (finalAttrs: {
   version = "1.9.1";
 
   src = fetchFromGitHub {
-    owner = "SyncYomi";
-    repo = "SyncYomi";
+    owner = "syncyomi";
+    repo = "syncyomi";
     tag = "v${finalAttrs.version}";
     hash = "sha256-O0C420esuCqA9cLIEOtD/5YMIi34eWTTVtyfB7HxRxE=";
   };
@@ -94,8 +94,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
-    homepage = "https://github.com/SyncYomi/SyncYomi";
-    changelog = "https://github.com/SyncYomi/SyncYomi/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/syncyomi/syncyomi";
+    changelog = "https://github.com/syncyomi/syncyomi/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       eriedaberrie
