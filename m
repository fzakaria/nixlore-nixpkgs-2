From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] labeler: tag haskell tests as topic: haskell
Date: Sat, 01 May 2021 11:27:57 +0000
Message-ID: <121386.patch.53de5c3c5c44@nixpkgs.nixlore.dev>
In-Reply-To: <121386@nixpkgs.nixlore.dev>
References: <121386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121386/commits/53de5c3c5c44a2d49fb14ac5e5579e96a11ef2a1
X-GitHub-Login: sternenseemann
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
