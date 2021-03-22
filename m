From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishnet: 2.2.5 -> 2.2.6
Date: Mon, 22 Mar 2021 07:32:01 +0000
Message-ID: <117177.patch.edf31ce93fda@nixpkgs.nixlore.dev>
In-Reply-To: <117177@nixpkgs.nixlore.dev>
References: <117177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117177/commits/edf31ce93fda9a23a73c4cb432db394240977070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fishnet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
index 8060943fa5ef..756fe93395a9 100644
--- a/pkgs/servers/fishnet/default.nix
+++ b/pkgs/servers/fishnet/default.nix
@@ -12,16 +12,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "fishnet";
-  version = "2.2.5";
+  version = "2.2.6";
 
   src = fetchFromGitHub {
     owner = "niklasf";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0gif9wagm9bzq7j3biasqvzp9lfvmxqr5wagqqybmhbn8ipj20a8";
+    sha256 = "sha256-WOrI0OFlPtrLTo0FkxmGJGQIomPfXXkFWqic/TkqrDY=";
   };
 
-  cargoSha256 = "0hqyh0nzfrm7m34kqixrlbc7w8d0k7v6psw8jg6zpwpfcmhqq15j";
+  cargoSha256 = "sha256-FzWDfTppBLwtkog8MjLeQImSbyph6T5wI0/vCVYyaSM=";
 
   preBuild = ''
     rmdir ./assets
