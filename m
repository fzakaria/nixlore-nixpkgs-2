From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prompt-toolkit: Add note to failing test
Date: Fri, 29 Jul 2022 14:28:50 +0000
Message-ID: <183337.rc933331377@nixpkgs.nixlore.dev>
In-Reply-To: <183337.patch.230a5a42b910@nixpkgs.nixlore.dev>
References: <183337@nixpkgs.nixlore.dev> <183337.patch.230a5a42b910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183337#discussion_r933331377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
> @@ -29,6 +29,8 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # tests/test_completion.py:206: AssertionError
> +  # https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1657
>    disabledTests = [

```suggestion
  disabledTests = [
    # tests/test_completion.py:206: AssertionError
    # https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1657
```
