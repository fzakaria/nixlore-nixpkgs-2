From: =?utf-8?q?Martin_Erts=C3=A5s?= <martiert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: Add libxcrypt for libcrypt.so.1
Date: Mon, 24 Oct 2022 06:56:53 +0000
Message-ID: <197497.patch.7d39ebe56c41@nixpkgs.nixlore.dev>
In-Reply-To: <197497@nixpkgs.nixlore.dev>
References: <197497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197497/commits/7d39ebe56c412a6bb515fb702cf4f6383b62ff75
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webex depends on it, and it has been made optional in glibc
---
 .../networking/instant-messengers/webex/default.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
index cee02cf32dba..bd75eb06f6f0 100644
--- a/pkgs/applications/networking/instant-messengers/webex/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webex/default.nix
@@ -25,6 +25,7 @@
 , udev
 , libxcb
 , libxkbcommon
+, libxcrypt
 , lshw
 , mesa
 , nspr
@@ -91,6 +92,7 @@ stdenv.mkDerivation rec {
     udev
     libxcb
     libxkbcommon
+    libxcrypt
     libX11
     libXcomposite
     libXcursor
