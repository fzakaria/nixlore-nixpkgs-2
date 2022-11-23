From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] sourcehut: gglgenVersion 0.17.2 -> 0.17.20
Date: Wed, 23 Nov 2022 23:02:11 +0000
Message-ID: <202608.patch.ab11bdc552e6@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/ab11bdc552e680d88c73db48f5eed916d4a9fd43
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes the builds of all the sourcehut packages after the recent
version bumps.
---
 .../version-management/sourcehut/fix-gqlgen-trimpath.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix b/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
index 629d767a1caf..7b5a4f4dfd3f 100644
--- a/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
+++ b/pkgs/applications/version-management/sourcehut/fix-gqlgen-trimpath.nix
@@ -1,5 +1,5 @@
 { unzip
-, gqlgenVersion ? "0.17.2"
+, gqlgenVersion ? "0.17.20"
 }:
 {
   overrideModAttrs = (_: {
