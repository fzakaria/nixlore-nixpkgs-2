From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Wed, 09 Jun 2021 12:42:32 +0000
Message-ID: <123378.rc648263016@nixpkgs.nixlore.dev>
In-Reply-To: <123378.patch.015fa4e53e0f@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.patch.015fa4e53e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r648263016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -155,7 +159,7 @@ in buildPythonPackage rec {
>    meta = with lib; {
>      description = "Python bindings for Qt5";
>      homepage    = "http://www.riverbankcomputing.co.uk";

```suggestion
    homepage    = "https://riverbankcomputing.com/";
```
