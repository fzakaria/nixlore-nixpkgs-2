From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] Include this
Date: Thu, 10 Sep 2020 14:14:11 +0000
Message-ID: <97663.patch.854b2af6534e@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/854b2af6534ef678a1bc7dc5565108c0c21bc488
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9d641034e19..fbc3fb001b34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9840,6 +9840,7 @@ in
   # Python package sets.
   python27Packages = lib.hiPrioSet (recurseIntoAttrs python27.pkgs);
   python35Packages = python35.pkgs;
+  python352Packages = python352.pkgs;
   python36Packages = python36.pkgs;
   python37Packages = recurseIntoAttrs python37.pkgs;
   python38Packages = recurseIntoAttrs python38.pkgs;
