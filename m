From: "vldn-dev" <mail@vldn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] purple-gowhatsapp: init at 0.4.1 - add to top-level
Date: Thu, 17 Dec 2020 17:42:54 +0000
Message-ID: <107109.patch.c1f479eabe98@nixpkgs.nixlore.dev>
In-Reply-To: <107109@nixpkgs.nixlore.dev>
References: <107109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107109/commits/c1f479eabe982d42a448ddc7bafce00ef6928e25
X-GitHub-Login: nullscm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0fd7827986..a1c5b7c29571 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23468,6 +23468,8 @@ in
 
   purple-discord = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-discord { };
 
+  purple-gowhatsapp = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-gowhatsapp { };
+
   purple-hangouts = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-hangouts { };
 
   purple-lurch = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-lurch { };
