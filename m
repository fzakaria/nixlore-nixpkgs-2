From: "Douglas Vought" <doug@vought.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freeswitch: fix bad formatting introduced from previous commits sorry
Date: Sun, 13 Aug 2023 05:28:39 +0000
Message-ID: <248834.patch.22875bf96dd5@nixpkgs.nixlore.dev>
In-Reply-To: <248834@nixpkgs.nixlore.dev>
References: <248834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248834/commits/22875bf96dd5854c121d00220781a54267f9608a
X-GitHub-Login: voughtdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/freeswitch/default.nix | 4 ++--
 pkgs/servers/sip/freeswitch/modules.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
index e9ca675347ea..7a36bf6f5721 100644
--- a/pkgs/servers/sip/freeswitch/default.nix
+++ b/pkgs/servers/sip/freeswitch/default.nix
@@ -112,8 +112,8 @@ stdenv.mkDerivation rec {
   '';
 
   strictDeps = true;
-  nativeBuildInputs = [ 
-    pkg-config autoreconfHook perl which yasm 
+  nativeBuildInputs = [
+    pkg-config autoreconfHook perl which yasm
   ] ++ lib.unique (lib.concatMap (mod: mod.nativeInputs) enabledModules);
   buildInputs = [
     openssl ncurses gnutls readline libjpeg
diff --git a/pkgs/servers/sip/freeswitch/modules.nix b/pkgs/servers/sip/freeswitch/modules.nix
index af362968da17..8eeab56c641e 100644
--- a/pkgs/servers/sip/freeswitch/modules.nix
+++ b/pkgs/servers/sip/freeswitch/modules.nix
@@ -239,4 +239,4 @@ in
   };
 
   freetdm = mk "../../libs/freetdm/mod_freetdm" [] [];
-}
\ No newline at end of file
+}
