From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: remove unneded trustme dependency
Date: Mon, 28 Feb 2022 02:15:09 +0000
Message-ID: <162045.rc815538618@nixpkgs.nixlore.dev>
In-Reply-To: <162045.rc815419556@nixpkgs.nixlore.dev>
References: <162045@nixpkgs.nixlore.dev> <162045.rc815419556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162045#discussion_r815538618
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -54,7 +53,6 @@ buildPythonPackage rec {
>      pytest-mock
>      pytest-xdist
>      pytestCheckHook
> -    trustme

Unfortunately, the python2 support is not there right now:
```
nix-build . -A python2Packages.requests
error: pytest-forked-1.4.0 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
