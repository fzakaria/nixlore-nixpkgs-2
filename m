From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/applications/office/zk/default.nix
Date: Tue, 26 Oct 2021 14:05:33 +0000
Message-ID: <143020.patch.40a464926172@nixpkgs.nixlore.dev>
In-Reply-To: <143020@nixpkgs.nixlore.dev>
References: <143020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143020/commits/40a4649261727c2a2459cbe63c46026785f117ad
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
index 1c185a2cf744..9da6073ff42f 100644
--- a/pkgs/applications/office/zk/default.nix
+++ b/pkgs/applications/office/zk/default.nix
@@ -4,7 +4,6 @@ buildGoModule rec {
   pname = "zk";
   version = "0.7.0";
 
-
   src = fetchFromGitHub {
     owner = "mickael-menu";
     repo = "zk";
