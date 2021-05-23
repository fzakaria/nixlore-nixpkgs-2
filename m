From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matrix-appservice-slack: set pname
Date: Sun, 23 May 2021 21:56:19 +0000
Message-ID: <124200.patch.a811e7385c6a@nixpkgs.nixlore.dev>
In-Reply-To: <124200@nixpkgs.nixlore.dev>
References: <124200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124200/commits/a811e7385c6a4dd8eeb871f994939ff99260fa75
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
index 9d21065dc02a..596739a45d73 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
@@ -13,6 +13,8 @@ let
   };
 in
 nodePackages.package.override {
+  pname = "matrix-appservice-slack";
+
   inherit src;
 
   nativeBuildInputs = [ pkgs.makeWrapper ];
