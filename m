From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wpa_supplicant: enable WNM (802.11v)
Date: Fri, 04 Feb 2022 22:51:52 +0000
Message-ID: <158174.patch.4fbcc67dc904@nixpkgs.nixlore.dev>
In-Reply-To: <158174@nixpkgs.nixlore.dev>
References: <158174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158174/commits/4fbcc67dc90452df6f119a4246d22fd2294a009f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides better roaming support.
---
 pkgs/os-specific/linux/wpa_supplicant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index db23aa5ef46a..7f9dcef60261 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
     CONFIG_TLS=openssl
     CONFIG_TLSV11=y
     CONFIG_VHT_OVERRIDES=y
+    CONFIG_WNM=y
     CONFIG_WPS=y
     CONFIG_WPS_ER=y
     CONFIG_WPS_NFS=y
