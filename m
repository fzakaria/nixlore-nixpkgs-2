From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: enable check
Date: Thu, 06 Oct 2022 23:12:26 +0000
Message-ID: <194829.patch.14c7e2dabdfb@nixpkgs.nixlore.dev>
In-Reply-To: <194829@nixpkgs.nixlore.dev>
References: <194829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194829/commits/14c7e2dabdfb91c60983cefd6b1d7cdba0631f70
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hugo/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
index d57f2270daf1..6e3da1c3613e 100644
--- a/pkgs/applications/misc/hugo/default.nix
+++ b/pkgs/applications/misc/hugo/default.nix
@@ -13,8 +13,6 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-is1dQJwvhygn95rbeHeGI97vDXo8ftnNqug4eERN3gI=";
 
-  doCheck = false;
-
   proxyVendor = true;
 
   tags = [ "extended" ];
