From: "jleightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! pandoc-rss: init at 1.0.1
Date: Thu, 29 Jun 2023 23:07:12 +0000
Message-ID: <240614.patch.d5c01f3f384d@nixpkgs.nixlore.dev>
In-Reply-To: <240614@nixpkgs.nixlore.dev>
References: <240614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240614/commits/d5c01f3f384dea88ec85794ea2a750a978f8c5db
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pandoc-rss/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/pandoc-rss/default.nix b/pkgs/tools/misc/pandoc-rss/default.nix
index d16e7703cc85..fa8752ff7e8b 100644
--- a/pkgs/tools/misc/pandoc-rss/default.nix
+++ b/pkgs/tools/misc/pandoc-rss/default.nix
@@ -12,5 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   doBuild = false;
+  buildInputs = [ date ];
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 }
