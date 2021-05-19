From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libAfterImage: don't use weird mmx flags
Date: Wed, 19 May 2021 07:11:47 +0000
Message-ID: <123638.patch.3ec06bc2eb27@nixpkgs.nixlore.dev>
In-Reply-To: <123638@nixpkgs.nixlore.dev>
References: <123638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123638/commits/3ec06bc2eb274c752923fbed4471f02b686ba629
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libAfterImage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libAfterImage/default.nix b/pkgs/development/libraries/libAfterImage/default.nix
index e43999a5ca93..6096c6a67b7f 100644
--- a/pkgs/development/libraries/libAfterImage/default.nix
+++ b/pkgs/development/libraries/libAfterImage/default.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation {
 
   configureFlags = [
     "--with-gif"
+    "--disable-mmx-optimization"
   ];
 
   meta = with lib; {
