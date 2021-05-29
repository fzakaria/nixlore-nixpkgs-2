From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mx-puppet-discord: set pname
Date: Sat, 29 May 2021 00:34:37 +0000
Message-ID: <124818.patch.b9c25438fd23@nixpkgs.nixlore.dev>
In-Reply-To: <124818@nixpkgs.nixlore.dev>
References: <124818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124818/commits/b9c25438fd23c42fb3e62b8efade45b33be49e4a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 166aabe0c7ccd972ea3be092ab900d3a637216ef)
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
 
