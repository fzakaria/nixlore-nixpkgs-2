From: "magnouvean" <85435692+magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Update pkgs/applications/networking/instant-messengers/ferdium/default.nix
Date: Thu, 19 May 2022 07:58:05 +0000
Message-ID: <173582.patch.9537ab11ca62@nixpkgs.nixlore.dev>
In-Reply-To: <173582@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582/commits/9537ab11ca628497c580ac650ca7f075e01d6238
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../networking/instant-messengers/ferdium/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 41bfaf920f83..0155dc2b785e 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -16,7 +16,6 @@ let
 in
 mkFranzDerivation' rec {
   pname = "ferdium";
-  name = "Ferdium";
   version = "6.0.0-nightly.40";
   src = fetchurl {
     url = "https://github.com/ferdium/ferdium-app/releases/download/v6.0.0-nightly.40/ferdium_6.0.0-nightly.40_amd64.deb";
