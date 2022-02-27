From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: remove unneded trustme dependency
Date: Sun, 27 Feb 2022 10:31:09 +0000
Message-ID: <162045.rc815419556@nixpkgs.nixlore.dev>
In-Reply-To: <162045.patch.8f548c8401d5@nixpkgs.nixlore.dev>
References: <162045@nixpkgs.nixlore.dev> <162045.patch.8f548c8401d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162045#discussion_r815419556
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -54,7 +53,6 @@ buildPythonPackage rec {
>      pytest-mock
>      pytest-xdist
>      pytestCheckHook
> -    trustme

`trustme` is/was needed for Python2 compatibility. I guess that we have to keep it as the package is not Python 3-only.
