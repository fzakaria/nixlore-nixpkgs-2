From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: remove duplicate "jeepney" in buildInputs
Date: Fri, 04 Mar 2022 02:11:05 +0000
Message-ID: <162697.patch.5390449f5ff4@nixpkgs.nixlore.dev>
In-Reply-To: <162697@nixpkgs.nixlore.dev>
References: <162697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162697/commits/5390449f5ff426cbc1df7920780fd591df5c5c86
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "jeepney" package appears twice in buildInputs.  This commit
removes one of the two copies.
---
 pkgs/applications/misc/calibre/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 5b3231856482..b3754fed1796 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -96,7 +96,6 @@ mkDerivation rec {
       feedparser
       html2text
       html5-parser
-      jeepney
       lxml
       markdown
       mechanize
