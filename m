From: "Jacob Alexander Tice" <jacob.a.tice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update vulkan.nix
Date: Sat, 06 May 2023 14:22:37 +0000
Message-ID: <230345.patch.70fb7b701c19@nixpkgs.nixlore.dev>
In-Reply-To: <230345@nixpkgs.nixlore.dev>
References: <230345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230345/commits/70fb7b701c19c18c279fa4550cf64ad5ffac0295
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 240405067807..09dcfe754df0 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -7,10 +7,10 @@ stdenv.mkDerivation rec {
   version = "1.30.1";
 
   src = fetchFromGitHub {
-    "owner": "Novum",
-    "repo": "vkQuake",
-    "rev": "6bc47356258cc901b2643a1bf4e47a12199a869a",
-    "sha256": "l+Qhwhc7rFjrWSBGDFdIup+Pbk3nRYBR/YZCk4UiKI0="
+    owner = "Novum";
+    repo = "vkQuake";
+    rev = "6bc47356258cc901b2643a1bf4e47a12199a869a";
+    sha256 = "l+Qhwhc7rFjrWSBGDFdIup+Pbk3nRYBR/YZCk4UiKI0="
 };
 
   sourceRoot = "source/Quake";
