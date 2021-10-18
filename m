From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/audio/cmusfm/default.nix
Date: Mon, 18 Oct 2021 20:45:23 +0000
Message-ID: <142135.patch.8cfa20f76eab@nixpkgs.nixlore.dev>
In-Reply-To: <142135@nixpkgs.nixlore.dev>
References: <142135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142135/commits/8cfa20f76eab7a5ed098926b743a64cbcb870ab7
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cmusfm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
index a87743590b63..17495ead355a 100644
--- a/pkgs/applications/audio/cmusfm/default.nix
+++ b/pkgs/applications/audio/cmusfm/default.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = lib.optional libnotifySupport "--enable-libnotify"
     ++ lib.optional debug "--enable-debug";
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
+
   buildInputs = [ curl gdk-pixbuf ]
     ++ lib.optional libnotifySupport libnotify;
 
