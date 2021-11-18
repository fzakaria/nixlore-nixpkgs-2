From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Thu, 18 Nov 2021 17:15:32 +0000
Message-ID: <146430.rc752458088@nixpkgs.nixlore.dev>
In-Reply-To: <146430.patch.ca7a71747d19@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.patch.ca7a71747d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r752458088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```

This is not allowed for pythonpackages because otherwise we would mix python versions.
