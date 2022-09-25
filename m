From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octoprint: fix build issue with flask-limiter dependency
Date: Sun, 25 Sep 2022 07:40:13 +0000
Message-ID: <192858.patch.30b404ddafb5@nixpkgs.nixlore.dev>
In-Reply-To: <192858@nixpkgs.nixlore.dev>
References: <192858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192858/commits/30b404ddafb52c2bdd613e58dcd3376167fc6f36
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/octoprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 366cfc6e9f54..476f3deef305 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -171,6 +171,7 @@ let
                     "zeroconf"
                     "Flask-Login"
                     "werkzeug"
+                    "Flask-Limiter"
                   ];
                 in
                 ''
