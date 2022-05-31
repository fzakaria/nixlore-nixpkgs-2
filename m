From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file: add alias libmagic
Date: Tue, 31 May 2022 14:48:52 +0000
Message-ID: <175610.patch.51ba42c52191@nixpkgs.nixlore.dev>
In-Reply-To: <175610@nixpkgs.nixlore.dev>
References: <175610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175610/commits/51ba42c52191a36efb8e72606bd36366239d5e2a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1df7461b98de..23ef7a3d1644 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5857,6 +5857,7 @@ with pkgs;
   file = callPackage ../tools/misc/file {
     inherit (windows) libgnurx;
   };
+  libmagic = builtins.trace "Using alias libmagic for file" file;
 
   filegive = callPackage ../tools/networking/filegive { };
 
