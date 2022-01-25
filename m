From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixStable: 2_6 -> 2_5
Date: Tue, 25 Jan 2022 07:35:27 +0000
Message-ID: <156665.patch.8a638479bfa8@nixpkgs.nixlore.dev>
In-Reply-To: <156665@nixpkgs.nixlore.dev>
References: <156665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156665/commits/8a638479bfa88c50d9c8afeb3448864743b60c14
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index bf2186a99faa..cfcc3c68c301 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -254,7 +254,7 @@ common =
 in rec {
   nix = nixStable;
 
-  nixStable = nix_2_6;
+  nixStable = nix_2_5;
 
   nix_2_3 = buildNix rec {
     version = "2.3.16";
