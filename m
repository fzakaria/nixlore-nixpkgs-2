From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] osu-lazer: fix build
Date: Fri, 04 Jun 2021 21:23:34 +0000
Message-ID: <125736.patch.08a3e533e015@nixpkgs.nixlore.dev>
In-Reply-To: <125736@nixpkgs.nixlore.dev>
References: <125736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125736/commits/08a3e533e015cb7dccdd287f7270c226172227b7
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/deps.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/osu-lazer/deps.nix b/pkgs/games/osu-lazer/deps.nix
index 0b6579bae064..f0f375ca2fa8 100644
--- a/pkgs/games/osu-lazer/deps.nix
+++ b/pkgs/games/osu-lazer/deps.nix
@@ -316,8 +316,8 @@
   })
   (fetchNuGet {
     name = "Microsoft.AspNetCore.App.Runtime.linux-x64";
-    version = "5.0.5";
-    sha256 = "026m19pddhkx5idwpi6mp1yl9yfcfgm2qjp1jh54mdja1d7ng0vk";
+    version = "5.0.6";
+    sha256 = "02zg279kpj5bb5vgyk85zz8w4i47aqxmyx8gx8f51wg32ximrgjj";
   })
   (fetchNuGet {
     name = "Microsoft.AspNetCore.Connections.Abstractions";
@@ -601,8 +601,8 @@
   })
   (fetchNuGet {
     name = "Microsoft.NETCore.App.Runtime.linux-x64";
-    version = "5.0.5";
-    sha256 = "1h5yry6k9bpqqis2fb1901csb8kipm7anm174fjj41r317vzfjfa";
+    version = "5.0.6";
+    sha256 = "1hjswra74753ndhxr4hkzdah34fdp2y6r050qfhvpj796c0k5rg0";
   })
   (fetchNuGet {
     name = "Microsoft.NETCore.Platforms";
