From: "Jacob Alexander Tice" <jacob.a.tice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update vulkan.nix
Date: Sat, 06 May 2023 14:22:38 +0000
Message-ID: <230345.patch.20a20ae91bc9@nixpkgs.nixlore.dev>
In-Reply-To: <230345@nixpkgs.nixlore.dev>
References: <230345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230345/commits/20a20ae91bc9cac162224165b68385bd68fb1b55
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 09dcfe754df0..926130c374d3 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
     owner = "Novum";
     repo = "vkQuake";
     rev = "6bc47356258cc901b2643a1bf4e47a12199a869a";
-    sha256 = "l+Qhwhc7rFjrWSBGDFdIup+Pbk3nRYBR/YZCk4UiKI0="
-};
+    sha256 = "l+Qhwhc7rFjrWSBGDFdIup+Pbk3nRYBR/YZCk4UiKI0=";
+}
 
   sourceRoot = "source/Quake";
 
