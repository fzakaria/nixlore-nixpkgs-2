From: "Malte-Christian" <3236302+malte-christian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gd: remove legacy '? null' calls
Date: Tue, 08 Feb 2022 19:28:06 +0000
Message-ID: <158698.patch.79176028eb40@nixpkgs.nixlore.dev>
In-Reply-To: <158698@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698/commits/79176028eb4067e82f6fd54cc0bf2e6c86426e51
X-GitHub-Login: malte-christian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gd/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index f4ed790fa4ad..24ec640663c7 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -5,11 +5,11 @@
 , pkg-config
 , zlib
 , libpng
-, libjpeg ? null
-, libwebp ? null
-, libtiff ? null
-, libXpm ? null
-, libavif ? null
+, libjpeg
+, libwebp
+, libtiff
+, libXpm
+, libavif
 , fontconfig
 , freetype
 }:
