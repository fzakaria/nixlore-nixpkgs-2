From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] sourcehut.metasrht: check buildGoModule
Date: Tue, 23 Jun 2020 01:15:39 +0000
Message-ID: <91324.patch.d3e0e7f41b8b@nixpkgs.nixlore.dev>
In-Reply-To: <91324@nixpkgs.nixlore.dev>
References: <91324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91324/commits/d3e0e7f41b8b94ae03b5578bd453f88d60424c42
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/meta.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/meta.nix b/pkgs/applications/version-management/sourcehut/meta.nix
index 5ba367223fb0..9d2f71eaebeb 100644
--- a/pkgs/applications/version-management/sourcehut/meta.nix
+++ b/pkgs/applications/version-management/sourcehut/meta.nix
@@ -12,8 +12,6 @@ let
     pname = "metasrht-api";
 
     vendorSha256 = "0k7i7j604wqvzjavmcsw7g2x059jkkgrgz1qyvzlqc0y4ws59xkq";
-
-    doCheck = false;
   };
 in buildPythonPackage rec {
   pname = "metasrht";
