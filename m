From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/by-name: Fix minor mistake in README
Date: Wed, 06 Sep 2023 17:30:30 +0000
Message-ID: <253668.patch.488840d203ee@nixpkgs.nixlore.dev>
In-Reply-To: <253668@nixpkgs.nixlore.dev>
References: <253668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253668/commits/488840d203eefe10b829bb7f89a7621077a13610
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index 8aecc3822cc6..fbdcfd7ecb79 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -67,7 +67,7 @@ So instead it is preferable to use the same generic parameter name `libbar`
 and override its value in [`pkgs/top-level/all-packages.nix`](../top-level/all-packages.nix):
 
 ```nix
-libfoo = callPackage ../by-name/so/somePackage/package.nix {
+libfoo = callPackage ../by-name/so/some-package/package.nix {
   libbar = libbar_2;
 };
 ```
