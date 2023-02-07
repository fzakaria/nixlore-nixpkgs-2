From: "Aaron Arinder" <aaronarinder@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rover: adding aaronarinder as maintainer
Date: Tue, 07 Feb 2023 19:09:54 +0000
Message-ID: <215180.patch.db8170d30796@nixpkgs.nixlore.dev>
In-Reply-To: <215180@nixpkgs.nixlore.dev>
References: <215180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215180/commits/db8170d30796d3492971f01d41a939117bd39ab3
X-GitHub-Login: aaronArinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rover/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rover/default.nix b/pkgs/development/tools/rover/default.nix
index 3099b2e72619..91852f751662 100644
--- a/pkgs/development/tools/rover/default.nix
+++ b/pkgs/development/tools/rover/default.nix
@@ -58,6 +58,6 @@ rustPlatform.buildRustPackage rec {
     description = "A CLI for interacting with ApolloGraphQL's developer tooling, including managing self-hosted and GraphOS graphs.";
     homepage = "https://www.apollographql.com/docs/rover";
     license = licenses.mit;
-    maintainers = [ maintainers.ivanbrennan ];
+    maintainers = [ maintainers.ivanbrennan maintainers.aaronarinder ];
   };
 }
