From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] fixed tonelib-gfx
Date: Wed, 23 Jun 2021 13:32:20 +0000
Message-ID: <127904.patch.675e2761952b@nixpkgs.nixlore.dev>
In-Reply-To: <127904@nixpkgs.nixlore.dev>
References: <127904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127904/commits/675e2761952b1cdad05062c18289d3c4f3d274ac
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tonelib-gfx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
index e105a01f6c17..124e93bf0b8a 100644
--- a/pkgs/applications/audio/tonelib-gfx/default.nix
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
 
   dontUnpack = "true";
 
-
   buildInputs = [
     dpkg
     gtk3
