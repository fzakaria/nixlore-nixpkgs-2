From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygments: set mainProgram
Date: Tue, 21 Mar 2023 11:37:44 +0000
Message-ID: <222340.patch.c6af85bfa0e8@nixpkgs.nixlore.dev>
In-Reply-To: <222340@nixpkgs.nixlore.dev>
References: <222340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222340/commits/c6af85bfa0e866fcb6d17658a399a4b4ac4f1fa8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygments/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
index 5015acb03f32..f3bcafff799f 100644
--- a/pkgs/development/python-modules/pygments/default.nix
+++ b/pkgs/development/python-modules/pygments/default.nix
@@ -44,6 +44,7 @@ let pygments = buildPythonPackage
     meta = with lib; {
       homepage = "https://pygments.org/";
       description = "A generic syntax highlighter";
+      mainProgram = "pygmentize";
       license = licenses.bsd2;
       maintainers = with maintainers; [ SuperSandro2000 ];
     };
