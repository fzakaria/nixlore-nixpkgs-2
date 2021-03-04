From: =?utf-8?q?Lio=E6=9D=8E=E6=AD=90?= <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantum-espresso: enable on darwin
Date: Thu, 04 Mar 2021 03:41:58 +0000
Message-ID: <115045.patch.51512d843aed@nixpkgs.nixlore.dev>
In-Reply-To: <115045@nixpkgs.nixlore.dev>
References: <115045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115045/commits/51512d843aed2fff8a0d85582a71973c27f38e52
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/chemistry/quantum-espresso/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
index 6d70e9f984f6..a348c51c2815 100644
--- a/pkgs/applications/science/chemistry/quantum-espresso/default.nix
+++ b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
@@ -38,7 +38,7 @@ configureFlags = if useMpi then [ "LD=${mpi}/bin/mpif90" ] else [ "LD=${gfortran
       '';
     homepage = "https://www.quantum-espresso.org/";
     license = licenses.gpl2;
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = [ maintainers.costrouc ];
   };
 }
