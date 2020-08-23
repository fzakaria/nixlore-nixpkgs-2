From: "Michael Xavier" <michael@michaelxavier.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.16.175 -> 0.16.1023
Date: Sun, 23 Aug 2020 23:52:18 +0000
Message-ID: <96128.patch.b111ecd89a97@nixpkgs.nixlore.dev>
In-Reply-To: <96128@nixpkgs.nixlore.dev>
References: <96128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96128/commits/b111ecd89a978720501d74e2d65736730ed67ec2
X-GitHub-Login: MichaelXavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation for change: minor version update. This package stops being
useful when it falls out of date.
---
 pkgs/servers/jackett/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index aaa762836bdd..d10739111bf7 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -2,16 +2,16 @@
 
 stdenv.mkDerivation rec {
   pname = "jackett";
-  version = "0.16.175";
+  version = "0.16.1023";
 
   src = {
     x86_64-linux = fetchurl {
       url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxAMDx64.tar.gz";
-      sha512 = "269n84qc8sfrmnidgrjywanbqr65mhkmk24dlqfi17pi0l27wi4fc4qmnjj683xwprz5hqjsmkqf963pbx4k3jaz0rp0jnizan91wij";
+      sha512 = "11cqj0iwy389n8v2xc862flbi09pppl14zz90xa6h0pkrwinlba9gai36l0iafsa9blfb17a1ysidn3ny1ipy8frvp3xgd8lq7ypd4i";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxARM64.tar.gz";
-      sha512 = "0dmyhprd2vi2z9q5g79psqgsc3w0zdac4s6k20rngi8jxm5jgphzrzcic4rgdijyryap99my619k447w701a08vh9sfcfk0fjg9pgwb";
+      sha512 = "1aw28mw07sngjjbazd6rzr03x45a6wljlfrqykqimlxm15khl4hj9hz11rcg0cp44fx4q7mb72r856mh5azlc0lrvh3i3sh4jgy3b6a";
     };
   }."${stdenv.targetPlatform.system}" or (throw "Missing hash for host system: ${stdenv.targetPlatform.system}");
 
