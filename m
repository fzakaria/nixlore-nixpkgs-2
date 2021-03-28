From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pulseeffects: formatting
Date: Sun, 28 Mar 2021 22:01:41 +0000
Message-ID: <117913.patch.c371cdee249a@nixpkgs.nixlore.dev>
In-Reply-To: <117913@nixpkgs.nixlore.dev>
References: <117913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117913/commits/c371cdee249afd66f4064d72c3c27aa4da792e4d
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/pulseeffects/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/pulseeffects/default.nix b/pkgs/applications/audio/pulseeffects/default.nix
index 9187b380f014..33b15e977e7a 100644
--- a/pkgs/applications/audio/pulseeffects/default.nix
+++ b/pkgs/applications/audio/pulseeffects/default.nix
@@ -46,7 +46,6 @@ let
   ];
 in stdenv.mkDerivation rec {
   pname = "pulseeffects";
-
   # 5.0.3 crashes. Test carefully before updating.
   # https://github.com/wwmm/pulseeffects/issues/927
   version = "5.0.2";
