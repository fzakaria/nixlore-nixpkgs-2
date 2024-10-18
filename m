From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.unstructured-inference: add paddleocr
Date: Fri, 18 Oct 2024 04:02:49 +0000
Message-ID: <253590.rc1805820158@nixpkgs.nixlore.dev>
In-Reply-To: <253590.patch.8632546c7c42@nixpkgs.nixlore.dev>
References: <253590@nixpkgs.nixlore.dev> <253590.patch.8632546c7c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253590#discussion_r1805820158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured-inference/default.nix b/pkgs/development/python-modules/unstructured-inference/default.nix
> @@ -90,10 +89,11 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "unstructured_inference" ];
>  
>    meta = with lib; {
> -    description = "";
> +    description = "hosted model inference code for layout parsing models";

```suggestion
    description = "Hosted model inference code for layout parsing models";
```
