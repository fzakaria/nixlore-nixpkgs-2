From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/github-to-sqlite/default.nix
Date: Fri, 11 Jun 2021 07:03:53 +0000
Message-ID: <126563.patch.175a9228c615@nixpkgs.nixlore.dev>
In-Reply-To: <126563@nixpkgs.nixlore.dev>
References: <126563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126563/commits/175a9228c6157d567837dda7ad06978d4fad13e1
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/github-to-sqlite/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/github-to-sqlite/default.nix b/pkgs/development/python-modules/github-to-sqlite/default.nix
index 005ef2a405aa..7853854ccd81 100644
--- a/pkgs/development/python-modules/github-to-sqlite/default.nix
+++ b/pkgs/development/python-modules/github-to-sqlite/default.nix
@@ -42,5 +42,4 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ sarcasticadmin ];
   };
-
 }
