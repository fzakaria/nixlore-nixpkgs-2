From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyregion: skip failing tests
Date: Thu, 09 Feb 2023 11:02:17 +0000
Message-ID: <215426.rc1101302950@nixpkgs.nixlore.dev>
In-Reply-To: <215426.patch.e7d911977671@nixpkgs.nixlore.dev>
References: <215426@nixpkgs.nixlore.dev> <215426.patch.e7d911977671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215426#discussion_r1101302950
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -47,6 +47,11 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook pytest-astropy ];
>  
> +  disabledTests = [

Perhaps an update to the latest release would help to get all tests to pass. The release included https://github.com/astropy/pyregion/pull/161 which seems to touch some tests.
