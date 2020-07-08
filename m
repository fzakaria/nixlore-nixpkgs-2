From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/networking/telepresence/default.nix
Date: Wed, 08 Jul 2020 19:33:13 +0000
Message-ID: <92743.patch.1498bccbf08d@nixpkgs.nixlore.dev>
In-Reply-To: <92743@nixpkgs.nixlore.dev>
References: <92743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92743/commits/1498bccbf08de9b94570325f9e461589fb2c2de2
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/telepresence/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
index 4fe06e7f4052..e0118bf0bb82 100644
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -15,8 +15,6 @@ let
           sha256 = "1lp5b0h9v59igf8wybjn42w6ajw08blhiqmjwp4r7qnvmvmyaxhh";
         };
 
-        nativeBuildInputs = p.nativeBuildInputs ++ [ git ];
-
         preBuild = ''
           export SETUPTOOLS_SCM_PRETEND_VERSION="${sshuttleTelepresenceRev}"
         '';
