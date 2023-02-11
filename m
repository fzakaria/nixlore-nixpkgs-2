From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.kguiaddons: use a better homepage
Date: Sat, 11 Feb 2023 05:23:56 +0000
Message-ID: <215770.patch.3e584ecc2f37@nixpkgs.nixlore.dev>
In-Reply-To: <215770@nixpkgs.nixlore.dev>
References: <215770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215770/commits/3e584ecc2f37a5ae3b76fbe4b249029d6cc3f26e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, it defaults to https://kde.org/, which doesn't have
anything on it specific to kguiaddons.

(cherry picked from commit 0b8e02e744aa8cfa504d516035d4f070895a1621)
---
 pkgs/development/libraries/kde-frameworks/kguiaddons.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kguiaddons.nix b/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
index 98f7e178fb64..9254043117ae 100644
--- a/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
+++ b/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
@@ -11,4 +11,6 @@ mkDerivation {
   propagatedBuildInputs = [ qtbase ];
 
   outputs = [ "out" "dev" ];
+
+  meta.homepage = "https://invent.kde.org/frameworks/kguiaddons";
 }
