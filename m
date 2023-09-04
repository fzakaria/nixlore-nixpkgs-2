From: "tnichols217" <62992267+tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] davinci-resolve: update payload request and URL of download
Date: Mon, 04 Sep 2023 07:03:46 +0000
Message-ID: <253230.patch.b000c41ca7da@nixpkgs.nixlore.dev>
In-Reply-To: <253230@nixpkgs.nixlore.dev>
References: <253230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253230/commits/b000c41ca7daf66dbc746e3d0230f8e2b2ea1dac
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 384a9eeee4ddccc42b98579efa58dbf9a19e4bed)
---
 pkgs/applications/video/davinci-resolve/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 459208f411cc1..bce79d7045376 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -74,6 +74,7 @@ let
             "email" = "someone@nixos.org";
             "phone" = "+31 71 452 5670";
             "country" = "nl";
+            "street" = "Hogeweide 346";
             "state" = "Province of Utrecht";
             "city" = "Utrecht";
             "product" = "DaVinci Resolve";
@@ -98,7 +99,7 @@ let
 
         curl \
           --retry 3 --retry-delay 3 \
-          --header "Host: sw.blackmagicdesign.com" \
+          --header "Host: sw.cloud.blackmagicdesign.com" \
           --header "Upgrade-Insecure-Requests: 1" \
           --header "$USERAGENT" \
           --header "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8" \
