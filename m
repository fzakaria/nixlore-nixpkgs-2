From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/58] sonic-lineup: stdenv -> gcc10Stdenv
Date: Sat, 28 May 2022 19:06:31 +0000
Message-ID: <175177.patch.b9af2b5afded@nixpkgs.nixlore.dev>
In-Reply-To: <175177@nixpkgs.nixlore.dev>
References: <175177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175177/commits/b9af2b5afded6f97f1c77e988fd759337e6935b0
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 897afa6c5826..8ca162b866bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29686,7 +29686,7 @@ with pkgs;
 
   socialscan = with python3.pkgs; toPythonApplication socialscan;
 
-  sonic-lineup = libsForQt5.callPackage ../applications/audio/sonic-lineup { };
+  sonic-lineup = libsForQt5.callPackage ../applications/audio/sonic-lineup { stdenv = gcc10StdenvCompat; };
 
   sonic-visualiser = libsForQt5.callPackage ../applications/audio/sonic-visualiser { };
 
