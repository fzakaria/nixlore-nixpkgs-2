From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sphinx-serve: init from python3Packages.sphinx-serve
Date: Wed, 21 Apr 2021 10:54:45 +0000
Message-ID: <120045.patch.063e5abdd268@nixpkgs.nixlore.dev>
In-Reply-To: <120045@nixpkgs.nixlore.dev>
References: <120045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120045/commits/063e5abdd268cf993df7b8bda1d8dda2676ca345
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ad15c084ab2..10f46475ebf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17474,6 +17474,8 @@ in
     fftw = fftwFloat;
   };
 
+  sphinx-serve = with python3Packages; toPythonApplication sphinx-serve;
+
   sphinxbase = callPackage ../development/libraries/sphinxbase { };
 
   sphinxsearch = callPackage ../servers/search/sphinxsearch { };
