From: =?utf-8?q?Amy_de_Buitl=C3=A9ir?= <amy@nualeargais.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] yambar: support both wayland and x11
Date: Fri, 19 Nov 2021 00:53:41 +0000
Message-ID: <146568.patch.998becc54020@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568/commits/998becc540206aa72b8ebc2ca412320ab62c36e2
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eef202ec974a..251496a00689 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26985,7 +26985,7 @@ with pkgs;
     i3GapsSupport = false;
   };
 
-  yambar = callPackage ../applications/misc/yambar { x11Support = true; waylandSupport = true; };
+  yambar = callPackage ../applications/misc/yambar { };
 
   polyphone = libsForQt514.callPackage ../applications/audio/polyphone { };
 
