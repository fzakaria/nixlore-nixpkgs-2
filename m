From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "sigi: 3.4.2 -> 3.4.3"
Date: Sat, 24 Sep 2022 16:20:19 +0000
Message-ID: <192786.patch.795eba73fdce@nixpkgs.nixlore.dev>
In-Reply-To: <192786@nixpkgs.nixlore.dev>
References: <192786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192786/commits/795eba73fdce43a024f85278b4a65aca7c97b909
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 52b12584465d23b009caf6c2cd4b705ecb302633.

It accidentally introduced a junk file in the root of the
repository.
---
   | 30 ------------------------------
 1 file changed, 30 deletions(-)
 delete mode 100644  

diff --git a/  b/ 
deleted file mode 100644
index be89fe02aa3b..000000000000
--- a/ 	
+++ /dev/null
@@ -1,30 +0,0 @@
-ARGC: 1
-ARGIND: 0
-ARGV: array, 1 elements
-BINMODE: 0
-CONVFMT: "%.6g"
-ENVIRON: array, 76 elements
-ERRNO: ""
-FIELDWIDTHS: ""
-FILENAME: "-"
-FNR: 21
-FPAT: "[^[:space:]]+"
-FS: " "
-FUNCTAB: array, 41 elements
-IGNORECASE: 0
-LINT: 0
-NF: 11
-NR: 21
-OFMT: "%.6g"
-OFS: " "
-ORS: "\n"
-PREC: 53
-PROCINFO: array, 28 elements
-RLENGTH: 0
-ROUNDMODE: "N"
-RS: "\n"
-RSTART: 0
-RT: "\n"
-SUBSEP: "\034"
-SYMTAB: array, 28 elements
-TEXTDOMAIN: "messages"
