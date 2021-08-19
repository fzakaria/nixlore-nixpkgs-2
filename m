From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/tools/dyff/default.nix
Date: Thu, 19 Aug 2021 08:16:52 +0000
Message-ID: <134772.patch.b9f4016e1c4d@nixpkgs.nixlore.dev>
In-Reply-To: <134772@nixpkgs.nixlore.dev>
References: <134772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134772/commits/b9f4016e1c4da0c572d25f4929a0e70b5fa4614e
X-GitHub-Login: edlimerkaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/dyff/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
index 85fb533e227b..4d2d03a68611 100644
--- a/pkgs/development/tools/dyff/default.nix
+++ b/pkgs/development/tools/dyff/default.nix
@@ -32,6 +32,5 @@ buildGoModule rec {
     homepage = "https://github.com/homeport/dyff";
     license = licenses.mit;
     maintainers = with maintainers; [ edlimerkaj ];
-
   };
 }
