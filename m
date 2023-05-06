From: "Jacob Alexander Tice" <jacob.a.tice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] remove invalid maintainer
Date: Sat, 06 May 2023 14:22:35 +0000
Message-ID: <230345.patch.572b67476b4a@nixpkgs.nixlore.dev>
In-Reply-To: <230345@nixpkgs.nixlore.dev>
References: <230345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230345/commits/572b67476b4a4af7b472884dc13170682ede542b
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 9340759652aa..da30061f4135 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation rec {
     '';
 
     platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ ylh daemonspudguy ];
+    maintainers = with maintainers; [ ylh ];
   };
 }
