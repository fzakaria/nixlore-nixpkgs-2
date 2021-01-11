From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinnwand, steck: update
Date: Mon, 11 Jan 2021 08:37:12 +0000
Message-ID: <108998.c757723021@nixpkgs.nixlore.dev>
In-Reply-To: <108998@nixpkgs.nixlore.dev>
References: <108998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108998#issuecomment-757723021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin patch:

```diff
diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
index 475e2c228de..807f241fa3e 100644
--- a/pkgs/servers/pinnwand/default.nix
+++ b/pkgs/servers/pinnwand/default.nix
@@ -39,6 +39,8 @@ in with python.pkgs; buildPythonApplication rec {

   checkInputs = [ pytestCheckHook ];

+  __darwinAllowLocalNetworking = true;
+
   passthru.tests = nixosTests.pinnwand;

   meta = with lib; {
   
```
