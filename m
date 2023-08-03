From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/file/default.nix
Date: Thu, 03 Aug 2023 22:22:01 +0000
Message-ID: <247040.patch.f0c74d421c7b@nixpkgs.nixlore.dev>
In-Reply-To: <247040@nixpkgs.nixlore.dev>
References: <247040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247040/commits/f0c74d421c7b089535ed437672caaa58af84eb13
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Adam Joseph <54836058+amjoseph-nixpkgs@users.noreply.github.com>
---
 pkgs/tools/misc/file/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index 589e5071da92..20082bd6194d 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     # Upstream patch to fix 32-bit tests.
-    # WIll be included in 5.46+ releases.
+    # Will be included in 5.46+ releases.
     ./32-bit-time_t.patch
   ];
 
