From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perplexity-mcp: 0-unstable-2026-11-25 -> 0-unstable-2026-12-12
Date: Sun, 13 Dec 2026 16:13:15 +0000
Message-ID: <601914.patch.d655c0e06430@nixpkgs.nixlore.dev>
In-Reply-To: <601914@nixpkgs.nixlore.dev>
References: <601914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601914/commits/d655c0e06430591f04e010acb58cefe3bcee0cf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perplexity-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/perplexity-mcp/package.nix b/pkgs/by-name/pe/perplexity-mcp/package.nix
index 9928a7e236dc..60821bb13934 100644
--- a/pkgs/by-name/pe/perplexity-mcp/package.nix
+++ b/pkgs/by-name/pe/perplexity-mcp/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "perplexity-mcp";
-  version = "0-unstable-2026-11-25";
+  version = "0-unstable-2026-12-12";
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "modelcontextprotocol";
-    rev = "51c650ae75515583d976dd473fe98d2d296c0f48";
-    hash = "sha256-qb8GSJUbmiWRcwsH1u6E/mQn4cpjvA9lGcO4pMFSqMs=";
+    rev = "6986216d51d2028f34625cf65055e04f0d5e7096";
+    hash = "sha256-nGuKYbqXPKwvhY2VNxIco3+IVdwIvF1zGa8H8Jqf5Q0=";
   };
 
   npmDepsHash = "sha256-o/IQAIPrvprH+DIsoPZklXdWs6oPh0lQbidJJUddunc=";
