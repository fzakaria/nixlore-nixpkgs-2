From: "GKasparov" <mizozahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] picom-next: Add correct package name
Date: Tue, 19 Oct 2021 05:14:19 +0000
Message-ID: <142171.patch.7ecf38787083@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/7ecf38787083e3efdda01fffffbafbe90682c820
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1e4eb1b47be..169efea003e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28862,6 +28862,7 @@ with pkgs;
   picom = callPackage ../applications/window-managers/picom {};
 
   picom-next = picom.overrideAttrs (oldAttrs: rec {
+  pname = "picom-next";
     version = "vNext";
       src = fetchFromGitHub {
       owner = "yshui";
