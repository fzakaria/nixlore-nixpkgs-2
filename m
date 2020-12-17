From: "vldn-dev" <mail@vldn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] purple-gowhatsapp: init at 0.4.1
Date: Thu, 17 Dec 2020 17:42:55 +0000
Message-ID: <107109.patch.9f0cdeb2851b@nixpkgs.nixlore.dev>
In-Reply-To: <107109@nixpkgs.nixlore.dev>
References: <107109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107109/commits/9f0cdeb2851b1806326a3276eeb3cde1c708850d
X-GitHub-Login: nullscm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/purple-gowhatsapp/default.nix                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix
index 7a54c0867441..44fe5cf79784 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pidgin }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "purple-gowhatsapp";
   version = "2020-12-08";
 
