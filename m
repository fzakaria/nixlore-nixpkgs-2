From: "Iwan" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Version variable in URL
Date: Mon, 22 Nov 2021 22:25:15 +0000
Message-ID: <147058.patch.fbb554fb290b@nixpkgs.nixlore.dev>
In-Reply-To: <147058@nixpkgs.nixlore.dev>
References: <147058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147058/commits/fbb554fb290b79ac9c9d13acb8909ad9dbe2f2dc
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/transcribe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/transcribe/default.nix b/pkgs/applications/audio/transcribe/default.nix
index b6292a08a622..29c753e7af12 100644
--- a/pkgs/applications/audio/transcribe/default.nix
+++ b/pkgs/applications/audio/transcribe/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
 
   src = if stdenv.hostPlatform.system == "x86_64-linux" then
     fetchzip {
-      url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-9.10.0.tar.gz";
+      url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-${version}.0.tar.gz";
       sha256 = "0y4g5xwncylw148lvs3ddvqnxs0vkrnc683nmpq2rg7jv2lzdqzb";
     }
   else throw "Platform not supported";
