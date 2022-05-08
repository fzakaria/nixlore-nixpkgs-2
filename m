From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] beets-unstable: document limit in pluginOverrides
Date: Sun, 08 May 2022 05:33:19 +0000
Message-ID: <172032.patch.ddf809d7805e@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032/commits/ddf809d7805edd0b4e5d7e5b2a957844697ff68d
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 58a746ee1aa7..a66b018678c6 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -39,6 +39,7 @@ lib.makeExtensible (self: {
       hash = "sha256-yWwxYSzSSmx2UfCn0EBH23hQGZKSRn/c8ryvxLUeHdM=";
     };
     pluginOverrides = {
+      # unstable has a new plugin, so we register it here.
       limit = { };
     };
   };
