From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sabnzbd: add missing dependencies
Date: Mon, 06 Dec 2021 20:12:44 +0000
Message-ID: <149116.patch.bf21a32f3778@nixpkgs.nixlore.dev>
In-Reply-To: <149116@nixpkgs.nixlore.dev>
References: <149116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149116/commits/bf21a32f37786aeff9dccee21a1cb5acb4420155
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89f90a0e356b2d7ecdfa43b5313f92d085face6b)
---
 pkgs/servers/sabnzbd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index 0669d1004be0..fc5061d75d56 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -17,6 +17,8 @@ let
     configobj
     feedparser
     sabyenc3
+    puremagic
+    guessit
   ]);
   path = lib.makeBinPath [ par2cmdline unrar unzip p7zip ];
 in stdenv.mkDerivation rec {
