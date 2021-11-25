From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maintainers/scripts: Remove commented code
Date: Thu, 25 Nov 2021 22:34:08 +0000
Message-ID: <147424.patch.cc2905b3666a@nixpkgs.nixlore.dev>
In-Reply-To: <147424@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424/commits/cc2905b3666ae4ea0061a6e2446a0bb24ea2abfe
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/check-maintainer-github-handles.sh | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/maintainers/scripts/check-maintainer-github-handles.sh b/maintainers/scripts/check-maintainer-github-handles.sh
index bf3dc5905ebc..2c38c7387c82 100755
--- a/maintainers/scripts/check-maintainer-github-handles.sh
+++ b/maintainers/scripts/check-maintainer-github-handles.sh
@@ -7,9 +7,6 @@
 set -o errexit -o noclobber -o nounset -o pipefail
 shopt -s failglob inherit_errexit
 
-# nixpkgs='<nixpkgs>'
-# if [ -n "$1" ]; then
-
 function checkCommits {
     local ret status tmp user
     user="$1"
