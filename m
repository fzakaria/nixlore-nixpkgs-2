From: "Cheng Shao" <cheng.shao@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Address code review
Date: Fri, 02 Apr 2021 12:49:15 +0000
Message-ID: <118317.patch.f996c880039d@nixpkgs.nixlore.dev>
In-Reply-To: <118317@nixpkgs.nixlore.dev>
References: <118317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118317/commits/f996c880039d064b4842bb339b4c02135f3981b5
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/code-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
index a4fd6d9c6354..8370dfb16a54 100644
--- a/pkgs/servers/code-server/default.nix
+++ b/pkgs/servers/code-server/default.nix
@@ -19,7 +19,7 @@ in stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "cdr";
     repo = "code-server";
-    rev = commit;
+    rev = "v${version}";
     sha256 = "0jgmf8d7hki1iv6yy1z0s5qjyxchxnwj8kv53jrwkllim08swbi3";
   };
 
