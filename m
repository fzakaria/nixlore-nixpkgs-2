From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinegrow: 7.03 -> 7.05.2
Date: Tue, 03 Jan 2023 10:42:14 +0000
Message-ID: <208860.patch.cf6a45f65b19@nixpkgs.nixlore.dev>
In-Reply-To: <208860@nixpkgs.nixlore.dev>
References: <208860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208860/commits/cf6a45f65b1956dd866f5840cea527552fe8a4ce
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also update url

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/editors/pinegrow/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
index 7117e8f193c5..446b73dc50c8 100644
--- a/pkgs/applications/editors/pinegrow/default.nix
+++ b/pkgs/applications/editors/pinegrow/default.nix
@@ -20,14 +20,14 @@ let
       version = "6.8";
       src = fetchurl {
         url = "https://download.pinegrow.com/PinegrowLinux64.${versions."6".version}.zip";
-        sha256 = "sha256-gqRmu0VR8Aj57UwYYLKICd4FnYZMhM6pTTSGIY5MLMk=";
+        hash = "sha256-gqRmu0VR8Aj57UwYYLKICd4FnYZMhM6pTTSGIY5MLMk=";
       };
     };
     "7" = {
-      version = "7.03";
+      version = "7.05.2";
       src = fetchurl {
-        url = "https://download.pinegrow.com/PinegrowLinux64.${versions."7".version}.zip";
-        sha256 = "sha256-MdaJBmOPr1+J235IZPd3EBzbDTiORginyVKsjSkKbpE=";
+        url = "https://github.com/Pinegrow/PinegrowReleases/releases/download/pg${builtins.substring 0 4 (versions."7".version)}/PinegrowLinux64.${versions."7".version}.zip";
+        hash = "sha256-Cvy4JwnQHMp7K0mKtIH8lk1bZ9hwa8nvtmimBK0UAf8=";
       };
     };
   };
