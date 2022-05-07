From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ruamel-yaml
Date: Sat, 07 May 2022 17:55:21 +0000
Message-ID: <171979.patch.fdaae157cadd@nixpkgs.nixlore.dev>
In-Reply-To: <171979@nixpkgs.nixlore.dev>
References: <171979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171979/commits/fdaae157cadd596550d9ac43bf5c2be2e63facbc
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reportengine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportengine/default.nix b/pkgs/development/python-modules/reportengine/default.nix
index e3b89782f1a8..15e7ce6a7d85 100644
--- a/pkgs/development/python-modules/reportengine/default.nix
+++ b/pkgs/development/python-modules/reportengine/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , flit
 , jinja2
-, ruamel_yaml
+, ruamel-yaml
 , matplotlib
 , pandas
 , pandoc
