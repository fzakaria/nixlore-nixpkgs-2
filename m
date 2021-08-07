From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: add maxSilent Hydra supports it https://github.com/NixOS/hydra/blob/master/src/hydra-eval-jobs/hydra-eval-jobs.cc#L172
Date: Sat, 07 Aug 2021 10:35:25 +0000
Message-ID: <132999.patch.afcc2a1bedd2@nixpkgs.nixlore.dev>
In-Reply-To: <132999@nixpkgs.nixlore.dev>
References: <132999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132999/commits/afcc2a1bedd249d425b3a9a6ad916e8d5870f465
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 40944bbab7f0bb3f76b8c789c2a0cbe7dafcb7cc)
---
 pkgs/stdenv/generic/check-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index ac62ad30829a..ba3c8eef20e6 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -231,6 +231,7 @@ let
     timeout = int;
 
     # Weirder stuff that doesn't appear in the documentation?
+    maxSilent = int;
     knownVulnerabilities = listOf str;
     name = str;
     version = str;
