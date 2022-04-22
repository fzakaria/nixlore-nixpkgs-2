From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/sonic-pi/default.nix
Date: Fri, 22 Apr 2022 20:27:39 +0000
Message-ID: <169851.patch.1cfb504ac526@nixpkgs.nixlore.dev>
In-Reply-To: <169851@nixpkgs.nixlore.dev>
References: <169851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169851/commits/1cfb504ac5264b453f2a6d7e1e5a82207539738e
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sonic-pi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index aeaed8178642..26825f2dcc70 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -18,7 +18,6 @@
 }:
 
 let
-
   pname = "sonic-pi";
   version = "3.3.1";
   src = fetchFromGitHub {
