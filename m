From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/labels.yml: label texlive tests as topic TeX
Date: Sun, 20 Aug 2023 13:24:13 +0000
Message-ID: <250348.patch.08c595ecc246@nixpkgs.nixlore.dev>
In-Reply-To: <250348@nixpkgs.nixlore.dev>
References: <250348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250348/commits/08c595ecc24648425cdbdf146008f39c4eca3231
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index fc6202f51cf0..c05c496cb102 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -170,6 +170,7 @@
 
 "6.topic: TeX":
   - doc/languages-frameworks/texlive.section.md
+  - pkgs/test/texlive/**
   - pkgs/tools/typesetting/tex/**/*
 
 "6.topic: vim":
