From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pipx: add meta.mainProgram
Date: Wed, 02 Aug 2023 03:39:11 +0000
Message-ID: <246699.patch.71a100d50a5c@nixpkgs.nixlore.dev>
In-Reply-To: <246699@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699/commits/71a100d50a5ca85f301dffc99541b44b382542db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/pipx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/pipx/default.nix b/pkgs/tools/package-management/pipx/default.nix
index 652a3f0d3829..d4c676e10c2a 100644
--- a/pkgs/tools/package-management/pipx/default.nix
+++ b/pkgs/tools/package-management/pipx/default.nix
@@ -77,6 +77,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/pipxproject/pipx";
     changelog = "https://github.com/pypa/pipx/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
+    mainProgram = "pipx";
     maintainers = with maintainers; [ yshym ];
   };
 }
