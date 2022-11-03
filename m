From: "Andrew Barchuk" <andrew@raindev.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Link nixpkgs manual for name/version guidelines
Date: Thu, 03 Nov 2022 23:04:43 +0000
Message-ID: <199420.patch.0d90ea227ffe@nixpkgs.nixlore.dev>
In-Reply-To: <199420@nixpkgs.nixlore.dev>
References: <199420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199420/commits/0d90ea227ffe1fd1dcdaee202d6ee30cd31108c7
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 4c4bea0ae252..ce9c65dcdd1d 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -37,6 +37,7 @@ Below is a short excerpt of some points in there:
 
     The old config generation system used impure shell scripts and could break in specific circumstances (see #1234).
 
+* Package name and version must follow [the nixpkgs manual guidelines](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming).
 * `meta.description` should:
   * Be capitalized.
   * Not start with the package name.
