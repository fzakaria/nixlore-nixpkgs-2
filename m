From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest_xdist: 2.1.0 -> 2.2.0
Date: Fri, 29 Jan 2021 17:59:14 +0000
Message-ID: <110601.rc566996846@nixpkgs.nixlore.dev>
In-Reply-To: <110601.patch.2aafd59a1b9c@nixpkgs.nixlore.dev>
References: <110601@nixpkgs.nixlore.dev> <110601.patch.2aafd59a1b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110601#discussion_r566996846
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psautohint/default.nix b/pkgs/development/python-modules/psautohint/default.nix
> @@ -30,14 +30,14 @@ buildPythonPackage rec {
> [...]
> +    pytestCheckHook
>      pytestcov
>      pytest_xdist
>    ];
>    disabledTests = [
> +    # Test that fails on pytest >= v6
> +    # https://github.com/adobe-type-tools/psautohint/issues/284#issuecomment-742800965
> +    "test_hashmap_old_version"

nvm, I'm stupid.
