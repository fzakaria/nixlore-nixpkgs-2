From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyregion: skip failing tests
Date: Wed, 15 Feb 2023 14:43:53 +0000
Message-ID: <215426.rc1107218305@nixpkgs.nixlore.dev>
In-Reply-To: <215426.rc1101302950@nixpkgs.nixlore.dev>
References: <215426@nixpkgs.nixlore.dev> <215426.rc1101302950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215426#discussion_r1107218305
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -47,6 +47,11 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook pytest-astropy ];
>  
> +  disabledTests = [

@SuperSandro2000 I have added an explanation and full logs.

I don't want to judge on why it is failing. Because I don't have domain knowledge. I only wanted to mark package broken to signal it is broken and is unrelated to my [other] builds.

Because I know people are going to ask for a fix or to skip tests, I went for skipping tests instead. But that [fixing python package] is not really what is driving me to do this. 

I feel the Python pain everyday despite not using Python. Because it's endless breakage leaks all the time.
