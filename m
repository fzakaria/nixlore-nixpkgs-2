From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: clarify python.sitePackages
Date: Fri, 24 Mar 2023 00:32:14 +0000
Message-ID: <222817.patch.9cf8b8bab36f@nixpkgs.nixlore.dev>
In-Reply-To: <222817@nixpkgs.nixlore.dev>
References: <222817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222817/commits/9cf8b8bab36f0574fdb455812ccfe6f7c28f7f9b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 doc/hooks/python.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/hooks/python.section.md b/doc/hooks/python.section.md
index 428ac24b9f7b..b7862650f167 100644
--- a/doc/hooks/python.section.md
+++ b/doc/hooks/python.section.md
@@ -1,3 +1,3 @@
 # Python {#setup-hook-python}
 
-Adds the `${python.sitePackages}` subdirectory of each build input to the `PYTHONPATH` environment variable.
+Adds the `python.sitePackages` subdirectory (i.e. `lib/pythonX.Y/site-packages`) of each build input to the `PYTHONPATH` environment variable.
