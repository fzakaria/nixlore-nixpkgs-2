From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.6.0 -> 0.6.1
Date: Sun, 13 Dec 2026 01:40:46 +0000
Message-ID: <601631.patch.a3a2b9702894@nixpkgs.nixlore.dev>
In-Reply-To: <601631@nixpkgs.nixlore.dev>
References: <601631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601631/commits/a3a2b9702894426222139688cb112bb3cc0b8d38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213014046.Yn6EMFPjvlvaOf_bkM3CGw_EwIZLmlPhzF5pjIDBWsg@z>

---
 pkgs/by-name/pr/prek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index e3b1794c3e7b..16f5ef9b6d26 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.6.0";
+  version = "0.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SkZNhy6vk3LSbHJ9DylwOxavBIIu7rXUTifQKsnjyaw=";
+    hash = "sha256-eZ/XmhoMFfL6gw1xpgGb4v5vPGDzw/Lzfs9AgdqEuzY=";
   };
 
-  cargoHash = "sha256-E6Zgxh/m9+2/jevdOGaMThfG6BZh2TpDUeeXcYYQ39Y=";
+  cargoHash = "sha256-X0GIMyzR93GU5camSrf52JD/C8h3PztDutJBIxXkCaQ=";
 
   nativeBuildInputs = [
     installShellFiles
