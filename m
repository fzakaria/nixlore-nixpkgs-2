From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnuradio.pkgs.grnet: disable for GR 3.10
Date: Sat, 15 Jan 2022 21:22:01 +0000
Message-ID: <155148.patch.dbda4fc20c93@nixpkgs.nixlore.dev>
In-Reply-To: <155148@nixpkgs.nixlore.dev>
References: <155148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155148/commits/dbda4fc20c937282e9965fe56995d6e935632529
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/gnuradio-modules/grnet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/gnuradio-modules/grnet/default.nix b/pkgs/development/gnuradio-modules/grnet/default.nix
index 568e63a77b8b..6e8b72a6565b 100644
--- a/pkgs/development/gnuradio-modules/grnet/default.nix
+++ b/pkgs/development/gnuradio-modules/grnet/default.nix
@@ -52,6 +52,7 @@ mkDerivation {
   pname = "gr-grnet";
   version = version.name;
   inherit src;
+  disabledForGRafter = "3.10";
 
   buildInputs = [
     boost
