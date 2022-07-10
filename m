From: =?utf-8?q?Vesa_Hagstr=C3=B6m?= <weeezes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall-grafana: Update dhall-grafana version
Date: Sun, 10 Jul 2022 10:44:55 +0000
Message-ID: <180972.patch.46b4914adc4f@nixpkgs.nixlore.dev>
In-Reply-To: <180972@nixpkgs.nixlore.dev>
References: <180972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180972/commits/46b4914adc4f0b30f4e4c36beb6bd7012a6a0692
X-GitHub-Login: weeezes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 49a3ee4801cf64f479e3f0bad839a5dd8e5b4932
---
 pkgs/development/dhall-modules/dhall-grafana.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/dhall-modules/dhall-grafana.nix b/pkgs/development/dhall-modules/dhall-grafana.nix
index d91b9c21895d..3314beb225d1 100644
--- a/pkgs/development/dhall-modules/dhall-grafana.nix
+++ b/pkgs/development/dhall-modules/dhall-grafana.nix
@@ -4,8 +4,8 @@ buildDhallGitHubPackage {
   name = "grafana";
   owner = "weeezes";
   repo = "dhall-grafana";
-  # 2021-11-12
-  rev = "d5630dc55deacf5100a99802a4df1d9680b263b3";
-  sha256 = "01320hpqgr5r4grsydmdl9yznmly1ssnlc9gcwa8rj1ah0a8xlgz";
+  # 2022-07-10
+  rev = "49a3ee4801cf64f479e3f0bad839a5dd8e5b4932";
+  sha256 = "1i8b98xx20b73afkmr78l4x4ci3dk2sc737hxkcaxp3sgncwnz1b";
   dependencies = [ Prelude ];
 }
