From: "Adam Joseph" <54836058+a-m-joseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/stdenv/generic/setup.sh
Date: Tue, 14 Jun 2022 22:30:39 +0000
Message-ID: <177693.patch.3abdc33aa2cd@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693/commits/3abdc33aa2cdda0ef46235529bf547356e22beea
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 9d2d9aecc5b0..e4eefa8558a0 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1028,7 +1028,7 @@ configurePhase() {
         # file.
         if (( $(find --version | grep -q 'GNU findutils') != 0 )); then
             echo 'the find in $PATH is not findutils'
-            exit -1
+            exit 1
         fi
 
         # replace `/usr/bin/file` with `file` in any `configure`
