From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ics: fix build
Date: Wed, 12 May 2021 07:25:48 +0000
Message-ID: <122684.rc630790242@nixpkgs.nixlore.dev>
In-Reply-To: <122684.rc630786106@nixpkgs.nixlore.dev>
References: <122684@nixpkgs.nixlore.dev> <122684.rc630786106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122684#discussion_r630790242
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ics/default.nix b/pkgs/development/python-modules/ics/default.nix
> @@ -9,21 +14,35 @@ buildPythonPackage rec {
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
> -    owner = "C4ptainCrunch";
> +    owner = "ics.py";
>      repo = "ics.py";

I guess that it would help if I clean my :eyeglasses: 

Thanks, updated.
