From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirage-im: add missing dependency
Date: Mon, 14 Mar 2022 11:50:59 +0000
Message-ID: <164104.patch.24b4b027dfea@nixpkgs.nixlore.dev>
In-Reply-To: <164104@nixpkgs.nixlore.dev>
References: <164104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164104/commits/24b4b027dfea9d60a7c0bcbb772cbf11c3804adc
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed in 5e851a1f9b586ff4207bff8e98fa33f97080644e (#155538), probably by mistake.
---
 .../networking/instant-messengers/mirage/default.nix             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
index f35db8e3a11b..bfe11b27218e 100644
--- a/pkgs/applications/networking/instant-messengers/mirage/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mirage/default.nix
@@ -65,6 +65,7 @@ mkDerivation rec {
     setuptools
     watchgod
     dbus-python
+    matrix-nio
   ];
 
   qmakeFlags = [
