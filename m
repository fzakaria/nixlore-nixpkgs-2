From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Mon, 28 Feb 2022 18:52:09 +0000
Message-ID: <161003.rc816163178@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.1f59c76c66a9@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.1f59c76c66a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r816163178
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

pull from python package set
```suggestion
{ lib
, python
, fetchFromGitHub
, buildPythonPackage
}:

buildPythonPackage rec {
```
