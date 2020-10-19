From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pycairo: drop xlibs
Date: Mon, 19 Oct 2020 01:53:14 +0000
Message-ID: <101022.rc507340547@nixpkgs.nixlore.dev>
In-Reply-To: <101022.patch.17739fa57026@nixpkgs.nixlore.dev>
References: <101022@nixpkgs.nixlore.dev> <101022.patch.17739fa57026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101022#discussion_r507340547
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
> @@ -21,7 +21,6 @@ buildPythonPackage rec {
>  
>    buildInputs = [
>      cairo
> -    xlibsWrapper
>    ];
>  
>    checkInputs = [ pytest ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
