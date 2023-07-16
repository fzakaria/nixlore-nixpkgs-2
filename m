From: "Mohamed Jumail" <jumail641@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/perl-packages.nix
Date: Sun, 16 Jul 2023 14:04:07 +0000
Message-ID: <243809.patch.d2fe917462c0@nixpkgs.nixlore.dev>
In-Reply-To: <243809@nixpkgs.nixlore.dev>
References: <243809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243809/commits/d2fe917462c0d42fbedb80f9ea728a8b8a3fbb8d
X-GitHub-Login: Jumail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stig <stig@stig.io>
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5609850a1b67..005d7797d890 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20234,7 +20234,7 @@ with self; {
     version = "0.23";
     src = fetchurl {
       url = "mirror://cpan/authors/id/A/AK/AKREAL/Proc-Daemon-0.23.tar.gz";
-      sha256 = "34c0b85b7948b431cbabc97cee580835e515ccf43badbd8339eb109474089b69";
+      hash = "sha256-NMC4W3lItDHLq8l87lgINeUVzPQ7rb2DOesQlHQIm2k=";
     };
     buildInputs = [ ProcProcessTable ];
     meta = {
