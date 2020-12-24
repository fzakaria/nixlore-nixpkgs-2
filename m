From: "Nima Vasseghi" <nmv@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-completion: Update GitHub hash
Date: Thu, 24 Dec 2020 01:48:20 +0000
Message-ID: <107511.patch.bead9a9e6e55@nixpkgs.nixlore.dev>
In-Reply-To: <107511@nixpkgs.nixlore.dev>
References: <107511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107511/commits/bead9a9e6e558dde46c354ec2485625fd4c4082f
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix checksum failures when building from source
---
 pkgs/shells/bash/bash-completion/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/bash-completion/default.nix b/pkgs/shells/bash/bash-completion/default.nix
index 5fda57048121..dbf0cc14ccfa 100644
--- a/pkgs/shells/bash/bash-completion/default.nix
+++ b/pkgs/shells/bash/bash-completion/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "scop";
     repo = "bash-completion";
     rev = version;
-    sha256 = "0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv";
+    sha256 = "1kyj62wp4sd8629r1gx5ggnkkjfkwvggj98d6cwlx14y3iri0l87";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
