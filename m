From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldapnomnom: unstable-2022-09-18 -> 1.0.5
Date: Sat, 24 Sep 2022 16:19:49 +0000
Message-ID: <192785.patch.afa46d5e76b9@nixpkgs.nixlore.dev>
In-Reply-To: <192785@nixpkgs.nixlore.dev>
References: <192785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192785/commits/afa46d5e76b93dba25d5a06513a1c8707f018caa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ldapnomnom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ldapnomnom/default.nix b/pkgs/tools/security/ldapnomnom/default.nix
index 15146232b1bd..ca52322a8f3d 100644
--- a/pkgs/tools/security/ldapnomnom/default.nix
+++ b/pkgs/tools/security/ldapnomnom/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "ldapnomnom";
-  version = "unstable-2022-09-18";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "lkarlslund";
     repo = pname;
-    rev = "c6560a58c74b663f46a5fed7b63986cf96f1e366";
-    hash = "sha256-tyPmCIO5ByO7pppe6dNtu+V8gtasQbzMkf5WrVG8S/I=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+lUEsnSUcGs8knkYaI6l1r5YJU82iMlcI6E/+aqyCoY=";
   };
 
   vendorSha256 = "sha256-psITrOXWh+3XXLSdo862ln8n7AkO00KB4mHyTdbDCkY=";
