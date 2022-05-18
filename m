From: "Ofek Lev" <ofekmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Wed, 18 May 2022 02:51:01 +0000
Message-ID: <173450.patch.944b5a58ced2@nixpkgs.nixlore.dev>
In-Reply-To: <173450@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450/commits/944b5a58ced20a167de382be64b4d04b34691efe
X-GitHub-Login: ofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatchling/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 3890be2a0905..6882a98cf8aa 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -15,7 +15,6 @@
 , build
 , python
 , requests
-, tomli
 , virtualenv
 }:
 
