From: "mwdomino" <mdominey@equinix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update repo to original author
Date: Wed, 09 Mar 2022 16:16:05 +0000
Message-ID: <163469.patch.f8599664f0d9@nixpkgs.nixlore.dev>
In-Reply-To: <163469@nixpkgs.nixlore.dev>
References: <163469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163469/commits/f8599664f0d981e050f18e7ef92f0cc588e8bb76
X-GitHub-Login: mwdomino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/keep-presence/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/keep-presence/default.nix b/pkgs/tools/misc/keep-presence/default.nix
index 4a7167a083e8..4bbef378fe53 100644
--- a/pkgs/tools/misc/keep-presence/default.nix
+++ b/pkgs/tools/misc/keep-presence/default.nix
@@ -24,10 +24,10 @@ let
       # to carrot69's (original author) repo to see if they would like
       # to merge.
       src = fetchFromGitHub {
-        owner = "mwdomino";
-        repo = "keep-presence-1";
-        rev = "1c65b84525c290c2633992028073ade45081361e";
-        sha256 = "0hha6z2ljh4ggks2d31wksxzk908wwqrm39y5j900kbg5x3aabz6";
+        owner = "carrot69";
+        repo = "keep-presence";
+        rev = "f55ba91bf78681e4e99e39ed63be4810c81e28c6";
+        sha256 = "1a4r35pbdmd73767x3g41c3chjxjwqf3y4n3dhmh31s1lx7cahmv";
       } + /src;
 
       propagatedBuildInputs = with pythonPkgs; [ setuptools pynput ];
