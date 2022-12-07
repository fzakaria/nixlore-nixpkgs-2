From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/bazarr: remove unfree predicate for unrar
Date: Wed, 07 Dec 2022 12:50:37 +0000
Message-ID: <204985.patch.484afbb69ecc@nixpkgs.nixlore.dev>
In-Reply-To: <204985@nixpkgs.nixlore.dev>
References: <204985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204985/commits/484afbb69ecc907887cb70b63d0ce31b321db064
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bazarr.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index 2e49c958dd00..e59833e5e945 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -16,7 +16,6 @@ in
         enable = true;
         listenPort = port;
       };
-      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) ["unrar"];
     };
 
   testScript = ''
