From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/tools/gotools/default.nix
Date: Tue, 02 Jun 2020 18:46:35 +0000
Message-ID: <89372.patch.79e055eb3b70@nixpkgs.nixlore.dev>
In-Reply-To: <89372@nixpkgs.nixlore.dev>
References: <89372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89372/commits/79e055eb3b70a16df924b369b8ebc9d319c6c287
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gotools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
index 255b664d95e3..f3cc37fa64aa 100644
--- a/pkgs/development/tools/gotools/default.nix
+++ b/pkgs/development/tools/gotools/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
   # Given that, we can't have the gopls binary be part of the gotools
   # derivation.
   #
-  # We have a seperate derivation to build the gopls tool.
+  # The attribute "gopls" provides the gopls binary.
   #
   # Related
   #
