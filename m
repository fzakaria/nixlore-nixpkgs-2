From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
Date: Wed, 03 Mar 2021 17:09:39 +0000
Message-ID: <115003.patch.829b8efb0577@nixpkgs.nixlore.dev>
In-Reply-To: <115003@nixpkgs.nixlore.dev>
References: <115003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115003/commits/829b8efb05770a553f0b1939cd308ac29929519e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/drone-runner-exec/default.nix   | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix b/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
index d2cce5abe3cf..373c6183725d 100644
--- a/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
+++ b/pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildGoModule
 , fetchFromGitHub
 }:
