From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/radio/sdrangel/default.nix
Date: Mon, 05 Dec 2022 01:30:05 +0000
Message-ID: <204571.patch.683fb0185827@nixpkgs.nixlore.dev>
In-Reply-To: <204571@nixpkgs.nixlore.dev>
References: <204571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204571/commits/683fb0185827c028f79ba6f868da3fa8daa1d837
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrangel/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index 3efa4d187e61..cac4144f544c 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -49,7 +49,6 @@ mkDerivation rec {
     repo = "sdrangel";
     rev = "v${version}";
     sha256 = "sha256-m5b51rR2l4EdF2kMogHIi1ojoy3UwuU0Q3pfB1ev300=";
-    fetchSubmodules = false;
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
