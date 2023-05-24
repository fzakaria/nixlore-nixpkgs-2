From: "rogarb" <rogarb@rgarbage.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inotify-tools: refactor fetchFromGitHub attributes
Date: Wed, 24 May 2023 07:56:02 +0000
Message-ID: <233767.patch.2b37d66776e5@nixpkgs.nixlore.dev>
In-Reply-To: <233767@nixpkgs.nixlore.dev>
References: <233767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233767/commits/2b37d66776e5bc0d699aaedcfcf8efba3c7376be
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation currently recommends to use `hash` instead of
`sha256`.

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
---
 pkgs/development/tools/misc/inotify-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
index e6115180e059..bd126ceb7c1b 100644
--- a/pkgs/development/tools/misc/inotify-tools/default.nix
+++ b/pkgs/development/tools/misc/inotify-tools/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "inotify-tools";
     owner = "inotify-tools";
     rev = finalAttrs.version;
-    sha256 = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
+    hash = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
   };
 
   configureFlags = [
