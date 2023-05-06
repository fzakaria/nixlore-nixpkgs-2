From: "Jacob Alexander Tice" <jacob.a.tice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update vulkan.nix
Date: Sat, 06 May 2023 14:22:39 +0000
Message-ID: <230345.patch.62e26627c0a1@nixpkgs.nixlore.dev>
In-Reply-To: <230345@nixpkgs.nixlore.dev>
References: <230345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230345/commits/62e26627c0a11e59d3818d89ffb47ac021cda8ed
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 926130c374d3..ed32a90cc705 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     repo = "vkQuake";
     rev = "6bc47356258cc901b2643a1bf4e47a12199a869a";
     sha256 = "l+Qhwhc7rFjrWSBGDFdIup+Pbk3nRYBR/YZCk4UiKI0=";
-}
+};
 
   sourceRoot = "source/Quake";
 
