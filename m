From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: fix github tag of iaqualink-py
Date: Mon, 22 Mar 2021 20:15:23 +0000
Message-ID: <117272.patch.815514f44786@nixpkgs.nixlore.dev>
In-Reply-To: <117272@nixpkgs.nixlore.dev>
References: <117272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117272/commits/815514f447868d216824176db98e64a3c6d01eea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index b2c1c1c8aab9..5ec7155d185a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -36,7 +36,7 @@ let
         src = fetchFromGitHub {
           owner = "flz";
           repo = "iaqualink-py";
-          rev = version;
+          rev = "v${version}";
           sha256 = "16mn6nd9x3hm6j6da99qhwbqs95hh8wx21r1h1m9csl76z77n9lh";
         };
         checkInputs = oldAttrs.checkInputs ++ [ python3.pkgs.asynctest ];
