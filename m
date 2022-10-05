From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] octoprint: fix build issue with flask-limiter dependency
Date: Wed, 05 Oct 2022 04:11:13 +0000
Message-ID: <194536.patch.30b404ddafb5@nixpkgs.nixlore.dev>
In-Reply-To: <194536@nixpkgs.nixlore.dev>
References: <194536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194536/commits/30b404ddafb52c2bdd613e58dcd3376167fc6f36
X-GitHub-Login: felixsinger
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
