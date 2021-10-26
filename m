From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freeeswitch: enable strictDeps
Date: Tue, 26 Oct 2021 12:11:39 +0000
Message-ID: <142985.patch.ad861506ba87@nixpkgs.nixlore.dev>
In-Reply-To: <142985@nixpkgs.nixlore.dev>
References: <142985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142985/commits/ad861506ba87d8a759a600d37c071d78b7be388d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef32c9e3b83c544e554c242a067770d456b3bac5)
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
