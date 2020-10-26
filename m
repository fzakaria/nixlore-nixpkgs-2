From: "Nasy" <nasyxx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update hash
Date: Mon, 26 Oct 2020 22:20:34 +0000
Message-ID: <101799.patch.5d1f9ac95833@nixpkgs.nixlore.dev>
In-Reply-To: <101799@nixpkgs.nixlore.dev>
References: <101799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101799/commits/5d1f9ac95833b40dc594ecf718af032b97bc5464
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/darling/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/darling/default.nix b/pkgs/os-specific/darwin/darling/default.nix
index 846831d0a879..1870938d435d 100644
--- a/pkgs/os-specific/darwin/darling/default.nix
+++ b/pkgs/os-specific/darwin/darling/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz";
-    sha256 = "11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf";
+    sha256 = "0krlrb75fcfa52kx1nvlpyxk060zk2931hfw6g86k5nmzfv9hyxa";
     postFetch = ''
       # Get rid of case conflict
       mkdir $out
