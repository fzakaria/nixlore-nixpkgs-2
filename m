From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.allure-behave,allure-pytest: 2.9.45 -> 2.10.0
Date: Tue, 23 Aug 2022 18:10:16 +0000
Message-ID: <188043.rc952965072@nixpkgs.nixlore.dev>
In-Reply-To: <188043.patch.5ba63af81846@nixpkgs.nixlore.dev>
References: <188043@nixpkgs.nixlore.dev> <188043.patch.5ba63af81846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188043#discussion_r952965072
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-pytest/default.nix b/pkgs/development/python-modules/allure-pytest/default.nix
> @@ -18,13 +18,13 @@
>  
>  buildPythonPackage rec {
>    pname = "allure-pytest";
> -  version = "2.9.45";
> +  version = "2.10.0";
>  
>    disabled = pythonOlder "3.4";

Probably also only support for Python 3.7 and above as upstream doesn't check against Python releases which are EOL (e.g., https://github.com/allure-framework/allure-python/blob/master/.github/workflows/build.yaml#L101).
