From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qrupdate: Add @doronbehar as maintainer
Date: Tue, 22 Sep 2020 21:27:00 +0000
Message-ID: <98499.patch.ed16fb06cef1@nixpkgs.nixlore.dev>
In-Reply-To: <98499@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499/commits/ed16fb06cef1fbcf055d7877fa129c8e08b27cae
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qrupdate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
index 424502dce0d4..33d98a492cd8 100644
--- a/pkgs/development/libraries/qrupdate/default.nix
+++ b/pkgs/development/libraries/qrupdate/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
     description = "Library for fast updating of qr and cholesky decompositions";
     homepage = "https://sourceforge.net/projects/qrupdate/";
     license = licenses.gpl3;
+    maintainers = with maintainers; [ doronbehar ];
     platforms = platforms.unix;
   };
 }
