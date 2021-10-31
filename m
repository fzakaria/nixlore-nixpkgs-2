From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Fix typo in repo revision
Date: Sun, 31 Oct 2021 16:48:59 +0000
Message-ID: <144010.patch.de09e9a079fd@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/de09e9a079fd7236cb1346ca86a9fd8fd0980caf
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index 3f9d609b10da..5a9d0189a411 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "named-data";
     repo = lib.toUpper pname;
-    rev = "$NFD-${version}";
+    rev = "NFD-${version}";
     sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
   };
 
