From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanomq: 0.13.1 -> 0.13.5
Date: Sat, 26 Nov 2022 21:12:26 +0000
Message-ID: <203121.patch.9bc2e7646ad4@nixpkgs.nixlore.dev>
In-Reply-To: <203121@nixpkgs.nixlore.dev>
References: <203121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203121/commits/9bc2e7646ad4b2ef575c1f48ef04e39190cd13c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mqtt/nanomq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mqtt/nanomq/default.nix b/pkgs/servers/mqtt/nanomq/default.nix
index b035169628a4..be2593bf53f6 100644
--- a/pkgs/servers/mqtt/nanomq/default.nix
+++ b/pkgs/servers/mqtt/nanomq/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "nanomq";
-  version = "0.13.1";
+  version = "0.13.5";
 
   src = fetchFromGitHub {
     owner = "emqx";
     repo = "nanomq";
     rev = version;
-    hash = "sha256-FJhM1IdS6Ee54JJqJXpvp0OcTJJo2NaB/uP8w3mf/Yw=";
+    hash = "sha256-Q5v4D5k3wPA5tS4aLpDQ+ifr0sBCM7D9NmeHFkQJ8OQ=";
     fetchSubmodules = true;
   };
 
