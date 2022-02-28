From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Mon, 28 Feb 2022 11:07:10 +0000
Message-ID: <161003.rc815787666@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.1f59c76c66a9@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.1f59c76c66a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r815787666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
, python3
, fetchFromGitHub
}:

python3.pkgs.buildPythonPackage rec {
```
