From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/perl-packages.nix
Date: Mon, 25 Oct 2021 17:00:38 +0000
Message-ID: <142876.patch.cd8ea6949cfc@nixpkgs.nixlore.dev>
In-Reply-To: <142876@nixpkgs.nixlore.dev>
References: <142876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142876/commits/cd8ea6949cfc04982eec410ad312f58f9437cd45
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d4c4a39b43fc..84d1b284d683 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11779,7 +11779,7 @@ let
     patches = [
       (fetchpatch {
         name = "deterministic-libnet.cfg";
-        url = "https://patch-diff.githubusercontent.com/raw/steve-m-hay/perl-libnet/pull/44.patch";
+        url = "https://github.com/steve-m-hay/perl-libnet/commit/7d076c4352f67ee4ed64092cfad3963a2321bd53.patch";
         sha256 = "0pg9w2m08janqn5nrp4x9w5hbcsyxz87hfskd21zzfrzjk8z28qv";
       })
     ];
