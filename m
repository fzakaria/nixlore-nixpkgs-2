From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mx-puppet-discord: set pname
Date: Sun, 23 May 2021 21:56:20 +0000
Message-ID: <124200.patch.166aabe0c7cc@nixpkgs.nixlore.dev>
In-Reply-To: <124200@nixpkgs.nixlore.dev>
References: <124200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124200/commits/166aabe0c7ccd972ea3be092ab900d3a637216ef
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mx-puppet-discord/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mx-puppet-discord/default.nix b/pkgs/servers/mx-puppet-discord/default.nix
index b3b72c2c5f2b..d2606148768d 100644
--- a/pkgs/servers/mx-puppet-discord/default.nix
+++ b/pkgs/servers/mx-puppet-discord/default.nix
@@ -16,7 +16,10 @@ let
   };
 
 in myNodePackages.package.override {
+  pname = "mx-puppet-discord";
+
   inherit src;
+
   nativeBuildInputs = [ nodePackages.node-pre-gyp pkg-config ];
   buildInputs = [ libjpeg pixman cairo pango ];
 
