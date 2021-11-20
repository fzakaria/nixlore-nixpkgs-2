From: "Yurii Matsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fprintd-tod: fix the build
Date: Sat, 20 Nov 2021 09:05:18 +0000
Message-ID: <146737.patch.5efc4fbb0c3c@nixpkgs.nixlore.dev>
In-Reply-To: <146737@nixpkgs.nixlore.dev>
References: <146737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146737/commits/5efc4fbb0c3c01334fd42d238cca18555ab95c5a
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fprintd/tod.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
index 157560bec524..4900124f8d19 100644
--- a/pkgs/tools/security/fprintd/tod.nix
+++ b/pkgs/tools/security/fprintd/tod.nix
@@ -3,7 +3,7 @@
 , libfprint-tod
 }:
 
-(fprintd.override { libfprint = libfprintd-tod; }).overrideAttrs (oldAttrs:
+(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (oldAttrs:
   let
     pname = "fprintd-tod";
     version = "1.90.9";
