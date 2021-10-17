From: "MoritzBoehme" <mr.x@moritzboeh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] synology-drive: use libsForQt5 instead of qt5
Date: Sun, 17 Oct 2021 11:20:57 +0000
Message-ID: <141977.patch.603d74c2e447@nixpkgs.nixlore.dev>
In-Reply-To: <141977@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977/commits/603d74c2e4472f0b29e11239d61f3355fbae5c97
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40fd1ba03387..6c87a3cb31fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26728,7 +26728,7 @@ with pkgs;
     mlt-qt5 = libsForQt514.mlt;
   };
 
-  synology-drive = callPackage ../applications/networking/synology-drive { };
+  synology-drive = libsForQt5.callPackage ../applications/networking/synology-drive { };
 
   taxi = callPackage ../applications/networking/ftp/taxi { };
 
