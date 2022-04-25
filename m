From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: use soapysdr-with-plugins
Date: Mon, 25 Apr 2022 13:38:48 +0000
Message-ID: <170253.patch.246c601f594c@nixpkgs.nixlore.dev>
In-Reply-To: <170253@nixpkgs.nixlore.dev>
References: <170253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170253/commits/246c601f594c6d1ca57a2ee606e0655951512fe9
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.9.nix     | 4 ++--
 pkgs/applications/radio/gnuradio/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.9.nix b/pkgs/applications/radio/gnuradio/3.9.nix
index 989722fdc3ec..13ae45dee716 100644
--- a/pkgs/applications/radio/gnuradio/3.9.nix
+++ b/pkgs/applications/radio/gnuradio/3.9.nix
@@ -22,7 +22,7 @@
 , uhd
 , SDL
 , gsl
-, soapysdr
+, soapysdr-with-plugins
 , libsodium
 , libsndfile
 , libunwind
@@ -237,7 +237,7 @@ let
     gr-soapy = {
       cmakeEnableFlag = "GR_SOAPY";
       runtime = [
-        soapysdr
+        soapysdr-with-plugins
       ];
     };
   };
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 14a4763259fa..0043a527bca7 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -24,7 +24,7 @@
 , uhd
 , SDL
 , gsl
-, soapysdr
+, soapysdr-with-plugins
 , libsodium
 , libsndfile
 , libunwind
@@ -256,7 +256,7 @@ let
     gr-soapy = {
       cmakeEnableFlag = "GR_SOAPY";
       runtime = [
-        soapysdr
+        soapysdr-with-plugins
       ];
     };
   };
