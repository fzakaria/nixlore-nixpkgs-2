From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: add guessit and puremagic to python env
Date: Mon, 04 Oct 2021 12:48:32 +0000
Message-ID: <140478.patch.460280ad70da@nixpkgs.nixlore.dev>
In-Reply-To: <140478@nixpkgs.nixlore.dev>
References: <140478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140478/commits/460280ad70da94b2fcb7cc970b258d61303d89cc
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sabnzbd/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index 0669d1004be0..402c81e7a682 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -13,9 +13,11 @@ let
     chardet
     cheetah3
     cherrypy
-    cryptography
     configobj
+    cryptography
     feedparser
+    guessit
+    puremagic
     sabyenc3
   ]);
   path = lib.makeBinPath [ par2cmdline unrar unzip p7zip ];
