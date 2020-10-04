From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.localzone: mark as broken
Date: Sun, 04 Oct 2020 15:08:44 +0000
Message-ID: <99568.patch.198f2da81aae@nixpkgs.nixlore.dev>
In-Reply-To: <99568@nixpkgs.nixlore.dev>
References: <99568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99568/commits/198f2da81aae1b4ed2dff30af6d9aaadfcf1413f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/localzone/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/localzone/default.nix b/pkgs/development/python-modules/localzone/default.nix
index 3827c2972058..0feaa1db55de 100644
--- a/pkgs/development/python-modules/localzone/default.nix
+++ b/pkgs/development/python-modules/localzone/default.nix
@@ -30,5 +30,6 @@ buildPythonPackage rec {
     homepage = "https://localzone.iomaestro.com";
     license = licenses.bsd3;
     maintainers = with maintainers; [ flyfloh ];
+    broken = true; # incompatible with dnspython>=2.0.0
   };
 }
