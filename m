From: "ldesgoui" <ldesgoui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: 0.0.12 -> 0.0.13
Date: Fri, 04 Dec 2020 21:33:51 +0000
Message-ID: <105917.patch.1799c2954fbe@nixpkgs.nixlore.dev>
In-Reply-To: <105917@nixpkgs.nixlore.dev>
References: <105917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105917/commits/1799c2954fbecd56a505204a2b1997b30062599e
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord prevents you from using the application if a new version is out.

(cherry picked from commit 42eed2e3efe8eaed64592e2609b895fad9aa436c)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 649e3b673df9..79040b51d424 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -7,10 +7,10 @@ in {
     pname = "discord";
     binaryName = "Discord";
     desktopName = "Discord";
-    version = "0.0.12";
+    version = "0.0.13";
     src = fetchurl {
       url = "https://dl.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
-      sha256 = "0qrzvc8cp8azb1b2wb5i4jh9smjfw5rxiw08bfqm8p3v74ycvwk8";
+      sha256 = "0d5z6cbj9dg3hjw84pyg75f8dwdvi2mqxb9ic8dfqzk064ssiv7y";
     };
   };
   ptb = callPackage ./base.nix rec {
