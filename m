From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wineStable: 5.0.2 -> 5.0.3
Date: Wed, 18 Nov 2020 18:43:19 +0000
Message-ID: <104198.patch.d69794bff125@nixpkgs.nixlore.dev>
In-Reply-To: <104198@nixpkgs.nixlore.dev>
References: <104198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104198/commits/d69794bff1257c20772fea6fa5f38898df4a925b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index 11ead75ade0f..3ccc72103aa8 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -13,9 +13,9 @@ let fetchurl = args@{url, sha256, ...}:
 in rec {
 
   stable = fetchurl rec {
-    version = "5.0.2";
+    version = "5.0.3";
     url = "https://dl.winehq.org/wine/source/5.0/wine-${version}.tar.xz";
-    sha256 = "1g7c5djbi262h6zivmxbk26rsflwq8mrghr7hci3ajw7f3s89hn2";
+    sha256 = "0byj6spn24zp0fjll56799wml47acgd7dgs5r3sxy4ym5wv3a6lw";
 
     ## see http://wiki.winehq.org/Gecko
     gecko32 = fetchurl rec {
