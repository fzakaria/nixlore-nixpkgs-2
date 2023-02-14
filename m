From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyregion: skip failing tests
Date: Tue, 14 Feb 2023 21:59:32 +0000
Message-ID: <215426.rc1106424487@nixpkgs.nixlore.dev>
In-Reply-To: <215426.rc1101302950@nixpkgs.nixlore.dev>
References: <215426@nixpkgs.nixlore.dev> <215426.rc1101302950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215426#discussion_r1106424487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -47,6 +47,11 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook pytest-astropy ];
>  
> +  disabledTests = [

Never the less please add a comment why the tests are disabled.
