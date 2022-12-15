From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] xfce.xfce4-cpufreq-plugin: 1.2.7 -> 1.2.8
Date: Thu, 15 Dec 2022 17:46:12 +0000
Message-ID: <206282.patch.1eb5c58c7891@nixpkgs.nixlore.dev>
In-Reply-To: <206282@nixpkgs.nixlore.dev>
References: <206282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206282/commits/1eb5c58c78914a0485b656c81262f0dd6c27b970
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix
index fb070ed3652d..bba028bfe536 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix
@@ -3,8 +3,8 @@
 mkXfceDerivation {
   category = "panel-plugins";
   pname = "xfce4-cpufreq-plugin";
-  version = "1.2.7";
-  sha256 = "sha256-M+BehEYcHZlnuYwBlI7F0aPxPGwExTL5I9Jf6W5ugOY=";
+  version = "1.2.8";
+  sha256 = "sha256-wEVv3zBS9PRLOMusFPzTnffVDvTaBnTCyGjstJRQRCo=";
 
   buildInputs = [ gtk3 libxfce4ui libxfce4util xfce4-panel xfconf ];
 
