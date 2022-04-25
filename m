From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.ffcv: fix build
Date: Mon, 25 Apr 2022 09:46:59 +0000
Message-ID: <170158.rc857447557@nixpkgs.nixlore.dev>
In-Reply-To: <170158.rc857232368@nixpkgs.nixlore.dev>
References: <170158@nixpkgs.nixlore.dev> <170158.rc857232368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170158#discussion_r857447557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
> @@ -19,16 +21,29 @@ buildPythonPackage rec {
> [...]
>  
>    pythonImportsCheck = [ "pytorch_pfn_extras" ];
>  
>    disabledTestPaths = [
>      # Requires optuna which is currently (2022-02-16) marked as broken.
>      "tests/pytorch_pfn_extras_tests/test_config_types.py"
>  
> +    # requires onnxruntime which was removed because of poor maintainability

https://github.com/NixOS/nixpkgs/pull/105951

https://github.com/NixOS/nixpkgs/pull/155058 wants to add it back.
