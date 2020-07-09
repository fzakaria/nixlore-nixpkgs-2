From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Add comment to mosquitto.nix file
Date: Thu, 09 Jul 2020 10:21:52 +0000
Message-ID: <92782.patch.672612ca9ac2@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/672612ca9ac23cc7e12c06635e2986caae9a1028
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/mosquitto.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
index a258e5a5cae9..9c5225048a99 100644
--- a/pkgs/tools/system/netdata/mosquitto.nix
+++ b/pkgs/tools/system/netdata/mosquitto.nix
@@ -1,3 +1,9 @@
+# The Netdata project uses a custom fork of Mosquitto that
+# incorporates support for some callback functionality they
+# require.
+#
+# Also see https://github.com/netdata/netdata/issues/8961
+
 { stdenv, fetchFromGitHub, c-ares, cmake, libwebsockets_3_2, openssl }:
 
 stdenv.mkDerivation rec {
