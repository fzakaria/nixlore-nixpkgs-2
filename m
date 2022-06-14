From: "Adam Joseph" <54836058+a-m-joseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/stdenv/generic/setup.sh
Date: Tue, 14 Jun 2022 22:30:40 +0000
Message-ID: <177693.patch.3bee12d2d2e5@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693/commits/3bee12d2d2e5db6ed5a9d6f70b3f7b88ccbbc22c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index e4eefa8558a0..6035d362f0ca 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1027,7 +1027,7 @@ configurePhase() {
         # analogous to `shellcheck shell=bash` at the top of this
         # file.
         if (( $(find --version | grep -q 'GNU findutils') != 0 )); then
-            echo 'the find in $PATH is not findutils'
+            echo 'The find contained in $PATH is not the GNU variant from the findutils package.'
             exit 1
         fi
 
