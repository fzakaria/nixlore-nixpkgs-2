From: "Dmitry Bogatov" <kaction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/build-support/libredirect/default.nix
Date: Tue, 28 Dec 2021 12:37:43 +0000
Message-ID: <152452.patch.f87971227015@nixpkgs.nixlore.dev>
In-Reply-To: <152452@nixpkgs.nixlore.dev>
References: <152452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152452/commits/f87971227015ba8f40cc17cc44a07b626a0775d8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Girol <symphorien@users.noreply.github.com>
---
 pkgs/build-support/libredirect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index 6d362b75d336..0c86ea9a7930 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -8,7 +8,7 @@ then throw ''
   builds, using something like following:
 
     nativeBuildInputs =
-      lib.optional (!stdenv.hostPlatform.isStatic) libredirect;
+      lib.optional (!stdenv.buildPlatform.isStatic) libredirect;
 
   and disable tests as necessary, although fixing tests to work without
   libredirect is even better.
