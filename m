From: "Ben Collins" <collins.ben@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add newline to match staging
Date: Wed, 30 Mar 2022 17:46:53 +0000
Message-ID: <166445.patch.7cfb8807125b@nixpkgs.nixlore.dev>
In-Reply-To: <166445@nixpkgs.nixlore.dev>
References: <166445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166445/commits/7cfb8807125bbaccf3855ff8ad00c96a6660aa5d
X-GitHub-Login: TheBenCollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.78.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/boost/1.78.nix b/pkgs/development/libraries/boost/1.78.nix
index 6b74c5fae1bb..a7ec9b0e04e4 100644
--- a/pkgs/development/libraries/boost/1.78.nix
+++ b/pkgs/development/libraries/boost/1.78.nix
@@ -12,3 +12,4 @@ callPackage ./generic.nix (args // rec {
     sha256 = "8681f175d4bdb26c52222665793eef08490d7758529330f98d3b29dd0735bccc";
   };
 })
+
