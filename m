From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! pretalx: init 2.3.1-494
Date: Sat, 13 May 2023 15:38:57 +0000
Message-ID: <231684.patch.828cf48d2ce0@nixpkgs.nixlore.dev>
In-Reply-To: <231684@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684/commits/828cf48d2ce01f970d96c01cddefca8de720f30d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/pretalx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/pretalx/default.nix b/pkgs/servers/web-apps/pretalx/default.nix
index 5901ca8afc4c..a1d78f52c69f 100644
--- a/pkgs/servers/web-apps/pretalx/default.nix
+++ b/pkgs/servers/web-apps/pretalx/default.nix
@@ -33,6 +33,7 @@ python.pkgs.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace setup.py \
+      --replace "django-bootstrap4~=3.0.0" "django-bootstrap4" \
       --replace "django-filter==23.2" "django-filter" \
       --replace "django-formtools~=2.3.0" "django-formtools" \
       --replace "requests~=2.30.0" "requests"
