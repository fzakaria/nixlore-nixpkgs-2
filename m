From: "Matt Whiteley" <mattwhiteley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zoom.us (darwin): 5.10.4.6592 -> 5.11.0.8323
Date: Wed, 22 Jun 2022 16:41:42 +0000
Message-ID: <178597.patch.7ecd95c35ed5@nixpkgs.nixlore.dev>
In-Reply-To: <178597@nixpkgs.nixlore.dev>
References: <178597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178597/commits/7ecd95c35ed55b2aa2652fc84c2d15387c05e747
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 06f9a2d3e8ee..bee1cb6ee0c4 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -44,19 +44,19 @@ let
 
   # Zoom versions are released at different times for each platform
   version = {
-    aarch64-darwin = "5.10.4.6592";
-    x86_64-darwin = "5.10.4.6592";
+    aarch64-darwin = "5.11.0.8323";
+    x86_64-darwin = "5.11.0.8323";
     x86_64-linux = "5.10.6.3192";
    }.${system} or throwSystem;
 
   srcs = {
     aarch64-darwin = fetchurl {
        url = "https://zoom.us/client/${version}/Zoom.pkg?archType=arm64";
-       sha256 = "0jg5f9hvb67hhfnifpx5fzz65fcijldy1znlia6pqflxwci3m5rq";
+       sha256 = "0ncry393mw7cz123fbq4n41zlvdf6wp95a64vxh9kwwb6xhf6rp5";
     };
     x86_64-darwin = fetchurl {
       url = "https://zoom.us/client/${version}/Zoom.pkg";
-      sha256 = "1p83691bid8kz5mw09x6l9zvjglfszi5vbhfmbbpiqhiqcxlfz83";
+      sha256 = "06p2cycj7d5nlw634m90680qb0yvdbz23zgyr9d414zji9d6v994";
     };
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
