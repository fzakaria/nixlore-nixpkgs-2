From: "Akshay" <nerdy@peppe.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update hash to v0.1.5 ref
Date: Fri, 09 Apr 2021 16:02:07 +0000
Message-ID: <118914.patch.b6461c156506@nixpkgs.nixlore.dev>
In-Reply-To: <118914@nixpkgs.nixlore.dev>
References: <118914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118914/commits/b6461c15650695681cefc7c77d0283697a4e6cff
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pista/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/pista/default.nix b/pkgs/tools/misc/pista/default.nix
index 8837f4cc5839..0a65c6e7528e 100644
--- a/pkgs/tools/misc/pista/default.nix
+++ b/pkgs/tools/misc/pista/default.nix
@@ -9,6 +9,7 @@ rustPlatform.buildRustPackage rec {
     repo = "pista";
     rev = "v${version}";
     sha256 = "1nrqgl5r5ja95g5xhfvkvfz72g318pqc7yj4fwl6xnad19smvms0";
+    fetchSubmodules = true;
   };
 
   cargoSha256 = "1qjg4z4nfqmiawczs4p4rf4mq250aqb5brd3hd2jcjdhqajksr90";
