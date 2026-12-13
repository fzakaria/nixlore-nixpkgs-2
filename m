From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/83] erosmb: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:27 +0000
Message-ID: <601939.patch.b64d8fc4000a@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/b64d8fc4000a02c527a8929b94e7da71343b8f33
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I6dc2c7118bccead2da3fcc1d7056f6896a6a6964
---
 pkgs/by-name/er/erosmb/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/er/erosmb/package.nix b/pkgs/by-name/er/erosmb/package.nix
index 145516f799fe..d83063d6f2ec 100644
--- a/pkgs/by-name/er/erosmb/package.nix
+++ b/pkgs/by-name/er/erosmb/package.nix
@@ -28,11 +28,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     six
   ];
 
-  # Project has no tests
-  doCheck = false;
-
-  doInstallCheck = true;
-
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/erosmb --help
