From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets-unstable: unstable-2022-05-08 -> unstable-2022-08-27
Date: Tue, 30 Aug 2022 00:34:21 +0000
Message-ID: <188888.patch.191189f35f6c@nixpkgs.nixlore.dev>
In-Reply-To: <188888@nixpkgs.nixlore.dev>
References: <188888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188888/commits/191189f35f6c4ff79f8cdb772d8497036231faf8
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index f68a0381e12a..c21861bfc276 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -31,12 +31,12 @@ lib.makeExtensible (self: {
   beets-minimal = self.beets.override { disableAllPlugins = true; };
 
   beets-unstable = callPackage ./common.nix {
-    version = "unstable-2022-05-08";
+    version = "unstable-2022-08-27";
     src = fetchFromGitHub {
       owner = "beetbox";
       repo = "beets";
-      rev = "e06cf7969bfdfa4773049699320471be45d56054";
-      hash = "sha256-yWwxYSzSSmx2UfCn0EBH23hQGZKSRn/c8ryvxLUeHdM=";
+      rev = "50bd693057de472470ab5175fae0cdb5b75811c6";
+      hash = "sha256-91v1StaByG60ryhQqByBXu6sFCjk0qT0nsUPnocSEE4=";
     };
     pluginOverrides = {
       # unstable has a new plugin, so we register it here.
