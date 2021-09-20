From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/bottles/default.nix
Date: Mon, 20 Sep 2021 00:36:06 +0000
Message-ID: <138594.patch.e5f37f45668b@nixpkgs.nixlore.dev>
In-Reply-To: <138594@nixpkgs.nixlore.dev>
References: <138594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138594/commits/e5f37f45668b0d237e292c128eda45d729926520
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index 30b1c8784566..221a92aac542 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
     owner = "bottlesdevs";
     repo = pname;
     rev = version;
-    hash = "sha256:0wdb6pc9gl6fnmd500smsq303snncaim284wgz7isjwhmwmfyw8m";
+    sha256 = "0wdb6pc9gl6fnmd500smsq303snncaim284wgz7isjwhmwmfyw8m";
   };
 
   postPatch = ''
