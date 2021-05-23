From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] matrix-appservice-irc: set pname
Date: Sun, 23 May 2021 21:56:18 +0000
Message-ID: <124200.patch.41e46599ea2b@nixpkgs.nixlore.dev>
In-Reply-To: <124200@nixpkgs.nixlore.dev>
References: <124200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124200/commits/41e46599ea2b6b947e14ccb3f1d38326bced3585
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
index 808e81370bbd..ab92c29ee3dc 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
@@ -10,6 +10,8 @@ let
   };
 in
 ourNodePackages."${packageName}".override {
+  pname = "matrix-appservice-irc";
+
   nativeBuildInputs = [ makeWrapper nodePackages.node-gyp-build ];
 
   postInstall = ''
