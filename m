From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aresponses: 2.1.0 -> 2.1.2
Date: Sun, 17 Jan 2021 13:46:49 +0000
Message-ID: <109616.c761815167@nixpkgs.nixlore.dev>
In-Reply-To: <109616@nixpkgs.nixlore.dev>
References: <109616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109616#issuecomment-761815167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin patch
```diff
diff --git a/pkgs/development/python-modules/aresponses/default.nix b/pkgs/development/python-modules/aresponses/default.nix
index 68d96ea43d6..53353a13788 100644
--- a/pkgs/development/python-modules/aresponses/default.nix
+++ b/pkgs/development/python-modules/aresponses/default.nix
@@ -44,6 +44,8 @@ buildPythonPackage rec {
     "test_passthrough"
   ];

+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "aresponses" ];

   meta = with lib; {
```
