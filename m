From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/workflows/editorconfig.yml: update editorconfig-checker
Date: Tue, 28 Feb 2023 18:25:20 +0000
Message-ID: <218850.patch.49b23ac662c5@nixpkgs.nixlore.dev>
In-Reply-To: <218850@nixpkgs.nixlore.dev>
References: <218850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218850/commits/49b23ac662c5de9b003d9388783dcbd102c75c94
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 549563d4ec26..8bfb9c1603b7 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -31,8 +31,8 @@ jobs:
     - uses: cachix/install-nix-action@v19
       with:
         # nixpkgs commit is pinned so that it doesn't break
-        # editorconfig-checker 2.4.0
-        nix_path: nixpkgs=https://github.com/NixOS/nixpkgs/archive/c473cc8714710179df205b153f4e9fa007107ff9.tar.gz
+        # editorconfig-checker 2.7.0
+        nix_path: nixpkgs=https://github.com/NixOS/nixpkgs/archive/3b02c3754fd88f0a9bcf289943159cac244e5745.tar.gz
     - name: install editorconfig-checker
       run: nix-env -iA editorconfig-checker -f '<nixpkgs>'
     - name: Checking EditorConfig
