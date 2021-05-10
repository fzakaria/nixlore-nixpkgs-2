From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freeeswitch: enable strictDeps
Date: Mon, 10 May 2021 12:51:16 +0000
Message-ID: <122445.patch.ef32c9e3b83c@nixpkgs.nixlore.dev>
In-Reply-To: <122445@nixpkgs.nixlore.dev>
References: <122445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122445/commits/ef32c9e3b83c544e554c242a067770d456b3bac5
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/freeswitch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
index 7c75c4636179..98a1223d2799 100644
--- a/pkgs/servers/sip/freeswitch/default.nix
+++ b/pkgs/servers/sip/freeswitch/default.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  strictDeps = true;
   nativeBuildInputs = [ pkg-config autoreconfHook perl which yasm ];
   buildInputs = [
     openssl ncurses gnutls readline libjpeg
