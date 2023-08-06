From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jami-daemon: use compatible libgit2
Date: Sun, 06 Aug 2023 17:09:45 +0000
Message-ID: <247549.patch.8b2ce9ffa87c@nixpkgs.nixlore.dev>
In-Reply-To: <247549@nixpkgs.nixlore.dev>
References: <247549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247549/commits/8b2ce9ffa87c9c6284c77aa4da57412cca4be2c9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/jami/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
index 87f65e6d05aa..8c57483ad577 100644
--- a/pkgs/applications/networking/instant-messengers/jami/default.nix
+++ b/pkgs/applications/networking/instant-messengers/jami/default.nix
@@ -20,7 +20,7 @@
 , jack
 , jsoncpp
 , libarchive
-, libgit2
+, libgit2_1_5
 , libnatpmp
 , libpulseaudio
 , libupnp
@@ -134,7 +134,7 @@ stdenv.mkDerivation rec {
       jack
       jsoncpp
       libarchive
-      libgit2
+      libgit2_1_5
       libnatpmp
       libpulseaudio
       libupnp
