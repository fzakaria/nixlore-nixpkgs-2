From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] octoprint: relax version constrains
Date: Tue, 22 Mar 2022 20:57:35 +0000
Message-ID: <165328.patch.d9b210878de0@nixpkgs.nixlore.dev>
In-Reply-To: <165328@nixpkgs.nixlore.dev>
References: <165328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165328/commits/d9b210878de05f1f31ec45414fb98bd0a7a0cebd
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/octoprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index c964ba8fda92..dbdc15cb9c7a 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -167,6 +167,7 @@ let
                     "wrapt"
                     "zeroconf"
                     "Flask-Login"
+                    "werkzeug"
                   ];
                 in
                 ''
