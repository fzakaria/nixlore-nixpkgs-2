From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonImportsCheckHook: restrict to propagated build inputs
Date: Fri, 29 Sep 2023 15:41:56 +0000
Message-ID: <257527.rc1341528254@nixpkgs.nixlore.dev>
In-Reply-To: <257527.rc1341132503@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev> <257527.rc1341132503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527#discussion_r1341528254
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-twisted/default.nix b/pkgs/development/python-modules/pytest-twisted/default.nix
> @@ -18,7 +18,7 @@ buildPythonPackage rec {
>      sha256 = "sha256-IJv1pkUs+/th3o8BWQLBTsgSZACRFQcHS7LuTOjf4xM=";
>    };
>  
> -  buildInputs = [
> +  propagatedBuildInputs = [

shoot, thats a holdover from before i added `pythonImportsExtrasCheck`
