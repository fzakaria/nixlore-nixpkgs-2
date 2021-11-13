From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libcst: 0.3.20 -> 0.3.21, python3Packages.json-schema-for-humans: 0.31.0 -> 0.39.1
Date: Sat, 13 Nov 2021 12:44:42 +0000
Message-ID: <145696.rc748720242@nixpkgs.nixlore.dev>
In-Reply-To: <145696.rc748700714@nixpkgs.nixlore.dev>
References: <145696@nixpkgs.nixlore.dev> <145696.rc748700714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145696#discussion_r748720242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
> @@ -15,11 +15,11 @@
> [...]
> -  version = "0.3.20";
> +  version = "0.3.21";
> +  format = "setuptools";
> +
>    disabled = pythonOlder "3.6";
>  
> -  # Some files for tests missing from PyPi
> -  # https://github.com/Instagram/LibCST/issues/331

We fetch many packages from GitHub instead of pypi. It doesn't really matter from where we fetch the package and switching that back wouldn't really do anything IMO.
