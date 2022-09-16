From: "Berezhnev Vladimir" <55622895+Tell396@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Version and SHA256 were updated.
Date: Fri, 16 Sep 2022 09:39:22 +0000
Message-ID: <191468.patch.91d8a8addf23@nixpkgs.nixlore.dev>
In-Reply-To: <191468@nixpkgs.nixlore.dev>
References: <191468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191468/commits/91d8a8addf236b726e0c0357c9fc789d4f7dd09a
X-GitHub-Login: vberezhnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 95173621b20d..cdba725e80e8 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -2,7 +2,7 @@
 let
   inherit (pkgs) callPackage fetchurl;
   versions = if stdenv.isLinux then {
-    stable = "0.0.19";
+    stable = "0.0.20";
     ptb = "0.0.29";
     canary = "0.0.135";
   } else {
@@ -21,17 +21,17 @@ let
       stable = fetchurl {
         url =
           "https://dl.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
-        sha256 = "GfSyddbGF8WA6JmHo4tUM27cyHV5kRAyrEiZe1jbA5A=";
+        sha256 = "ddfef2bb18a0105ddef2a8427ad087281b55e17507b31fe26226820978eca58c";
       };
       ptb = fetchurl {
         url =
           "https://dl-ptb.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
-        sha256 = "d78NnQZ3MkLje8mHrI6noH2iD2oEvSJ3cDnsmzQsUYc=";
+        sha256 = "5dff4f8bb39b52a82706a4733ccc1397ce103073c78742684fc5120576c3c272";
       };
       canary = fetchurl {
         url =
           "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
-        sha256 = "sha256-dmG+3BWS1BMHHQAv4fsXuObVeAJBeD+TqnyQz69AMac=";
+        sha256 = "1ad4cf58374aa3a5fb70f58a445835285175f7104b65d4ace422e324f8d3eccd";
       };
     };
     x86_64-darwin = {
