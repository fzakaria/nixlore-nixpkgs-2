From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/87] labeler: tag haskell tests as topic: haskell
Date: Mon, 03 May 2021 21:38:52 +0000
Message-ID: <121627.patch.111151c4bc57@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/111151c4bc57287ef449eb4f06083d6aedccaa19
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 1b0392692ed8..b9b9954a2be8 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -54,6 +54,7 @@
   - pkgs/development/haskell-modules/**/*
   - pkgs/development/tools/haskell/**/*
   - pkgs/top-level/haskell-packages.nix
+  - pkgs/test/haskell/**/*
 
 "6.topic: kernel":
   - pkgs/build-support/kernel/**/*
