From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python311Packages.goocalendar: specifiy license
Date: Sun, 13 Aug 2023 09:58:05 +0000
Message-ID: <248891.patch.63bc7f8f35b1@nixpkgs.nixlore.dev>
In-Reply-To: <248891@nixpkgs.nixlore.dev>
References: <248891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248891/commits/63bc7f8f35b1d8515c1913ae15d62c80035aed27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/goocalendar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/goocalendar/default.nix b/pkgs/development/python-modules/goocalendar/default.nix
index bd26568b7047..9e1be50b436b 100644
--- a/pkgs/development/python-modules/goocalendar/default.nix
+++ b/pkgs/development/python-modules/goocalendar/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     description = "A calendar widget for GTK using PyGoocanvas.";
     homepage = "https://goocalendar.tryton.org/";
     changelog = "https://foss.heptapod.net/tryton/goocalendar/-/blob/${version}/CHANGELOG";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.udono ];
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ udono ];
   };
 }
