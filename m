From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subarulink: init at 0.3.11
Date: Sun, 10 Jan 2021 00:52:51 +0000
Message-ID: <108724.c757392276@nixpkgs.nixlore.dev>
In-Reply-To: <108724@nixpkgs.nixlore.dev>
References: <108724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108724#issuecomment-757392276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin patch

```diff
diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
index cb7ac728696..4d88604a51c 100644
--- a/pkgs/development/python-modules/subarulink/default.nix
+++ b/pkgs/development/python-modules/subarulink/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];

+   __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "subarulink" ];

   meta = with lib; {
```
