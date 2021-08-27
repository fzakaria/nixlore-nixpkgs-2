From: "Mihai Fufezan" <fufexan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-canary: 0.0.126 -> 0.0.128
Date: Fri, 27 Aug 2021 07:16:06 +0000
Message-ID: <135870.patch.861350f65beb@nixpkgs.nixlore.dev>
In-Reply-To: <135870@nixpkgs.nixlore.dev>
References: <135870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135870/commits/861350f65bebd7ad8b15fc6dfe5c0d3137ff04a6
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index d2d8c9a3ec5d..d9d9d640a22d 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -27,10 +27,10 @@ in {
     pname = "discord-canary";
     binaryName = "DiscordCanary";
     desktopName = "Discord Canary";
-    version = "0.0.126";
+    version = "0.0.128";
     src = fetchurl {
       url = "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
-      sha256 = "EraTDRKd6t0c9U68tSRdGkeB1hfqNS4KUewEXwkL8io=";
+      sha256 = "sha256-cw0YBMlapk4QLKiU8ErzzyDaPIXkosUSu7ycRV8VraM=";
     };
   };
 }.${branch}
