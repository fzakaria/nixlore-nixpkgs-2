From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Drop an unneeded pkgs.
Date: Sat, 30 Jul 2022 18:46:40 +0000
Message-ID: <184021.patch.149349a4f082@nixpkgs.nixlore.dev>
In-Reply-To: <184021@nixpkgs.nixlore.dev>
References: <184021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184021/commits/149349a4f082a460c81aa433416e53d76a91c08a
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 4f0b8b497adf..e8f6d7a7ed58 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -129,7 +129,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     pname = "Boogie";
     version = "2.15.7";
 
-    src = pkgs.fetchFromGitHub {
+    src = fetchFromGitHub {
       owner = "boogie-org";
       repo = "boogie";
       rev = "v${version}";
