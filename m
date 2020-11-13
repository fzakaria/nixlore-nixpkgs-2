From: "Jeff Labonte" <grimsleepless@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] brave: 1.15.76 -> 1.16.72
Date: Fri, 13 Nov 2020 05:05:14 +0000
Message-ID: <103658.patch.31910dc020f9@nixpkgs.nixlore.dev>
In-Reply-To: <103658@nixpkgs.nixlore.dev>
References: <103658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103658/commits/31910dc020f9cef60e914edddfba1301a277b962
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13e4f189a1db7d1d9090d5da60d0eec09f18fdbf)
Reason: The browser must be kept up-to-date
---
 pkgs/applications/networking/browsers/brave/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index fc4b5521b0d9..f0abf2a79fe3 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -86,11 +86,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "brave";
-  version = "1.15.76";
+  version = "1.16.72";
 
   src = fetchurl {
     url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-    sha256 = "3b054584c2272a9eeb9029f754cabaf4804db295fd0e6b84ead680b08af38d48";
+    sha256 = "0gcmbqkrkdrjj0cc34bp56iqawhyfz46k7q8x82pw9b1rbjp1x6k";
   };
 
   dontConfigure = true;
