From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/path/tests/prop.sh: Add --show-trace
Date: Mon, 26 Jun 2023 11:43:59 +0000
Message-ID: <239913.patch.e801ad1ecdce@nixpkgs.nixlore.dev>
In-Reply-To: <239913@nixpkgs.nixlore.dev>
References: <239913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239913/commits/e801ad1ecdce8016357d1b33dfa716505b265275
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e17f4dae6f3c7cb176804be4c5a610ce0612dd71)
---
 lib/path/tests/prop.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/path/tests/prop.sh b/lib/path/tests/prop.sh
index e48c6667fa08..9fea52157783 100755
--- a/lib/path/tests/prop.sh
+++ b/lib/path/tests/prop.sh
@@ -71,7 +71,7 @@ fi
 
 # Precalculate all normalisations with a single Nix call. Calling Nix for each
 # string individually would take way too long
-nix-instantiate --eval --strict --json \
+nix-instantiate --eval --strict --json --show-trace \
     --argstr libpath "$TEST_LIB" \
     --argstr dir "$tmp/strings" \
     "$SCRIPT_DIR"/prop.nix \
