From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tests.texlive.opentype-fonts: use scheme-small
Date: Sun, 13 Aug 2023 19:00:42 +0000
Message-ID: <248960.patch.89da73e92ede@nixpkgs.nixlore.dev>
In-Reply-To: <248960@nixpkgs.nixlore.dev>
References: <248960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248960/commits/89da73e92edec4b1bc77722284f4b00a2e5071e4
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/texlive/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index d206ab7bdee4..704e277312f2 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -43,7 +43,7 @@ rec {
     lualatex = mkTeXTest {
       name = "opentype-fonts-lualatex";
       format = "lualatex";
-      texLive = texlive.combine { inherit (texlive) scheme-medium libertinus-fonts; };
+      texLive = texlive.combine { inherit (texlive) scheme-small libertinus-fonts; };
       text = ''
         \documentclass{article}
         \usepackage{fontspec}
