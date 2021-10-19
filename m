From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] picom-next: correct version string
Date: Tue, 19 Oct 2021 05:14:20 +0000
Message-ID: <142171.patch.068610ff6a60@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/068610ff6a60bf17e6bb94e97a90b103e3195308
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 169efea003e8..5f6ffd073d29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28863,7 +28863,7 @@ with pkgs;
 
   picom-next = picom.overrideAttrs (oldAttrs: rec {
   pname = "picom-next";
-    version = "vNext";
+    version = "unstable-2021-11-01";
       src = fetchFromGitHub {
       owner = "yshui";
       repo = "picom";
