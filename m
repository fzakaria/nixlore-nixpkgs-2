From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] spotify/default.nix: add callPackage ./spotify-adblock.nix
Date: Tue, 13 Apr 2021 21:34:40 +0000
Message-ID: <119367.patch.26dbce7bcc0d@nixpkgs.nixlore.dev>
In-Reply-To: <119367@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367/commits/26dbce7bcc0d9f111bc1eceec38c4b5449d66921
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 3be5af2755be..30c6208cb104 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -63,6 +63,8 @@ let
     zlib
   ];
 
+  spotify-adblock = callPackage ./spotify-adblock.nix {};
+
 in
 
 stdenv.mkDerivation {
