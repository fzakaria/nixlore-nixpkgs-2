From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antsimulator: 3.1 -> 4.2
Date: Fri, 04 Mar 2022 00:59:55 +0000
Message-ID: <162690.patch.3a4cda704b77@nixpkgs.nixlore.dev>
In-Reply-To: <162690@nixpkgs.nixlore.dev>
References: <162690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162690/commits/3a4cda704b7767a5ff2f3240c81d562f131b3981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/antsimulator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/antsimulator/default.nix b/pkgs/games/antsimulator/default.nix
index bac481c88f35..f25c577a6044 100644
--- a/pkgs/games/antsimulator/default.nix
+++ b/pkgs/games/antsimulator/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "antsimulator";
-  version = "3.1";
+  version = "4.2";
 
   src = fetchFromGitHub {
     owner = "johnBuffer";
     repo = "AntSimulator";
     rev = "v${version}";
-    sha256 = "sha256-1KWoGbdjF8VI4th/ZjAzASgsLEuS3xiwObulzxQAppA=";
+    sha256 = "sha256-s3edG1NR0MoOMUkxDnaKWEYztlX8kCECcBHumxV9V8U=";
   };
 
   nativeBuildInputs = [ cmake ];
