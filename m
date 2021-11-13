From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libcst: 0.3.20 -> 0.3.21, python3Packages.json-schema-for-humans: 0.31.0 -> 0.39.1
Date: Sat, 13 Nov 2021 08:58:08 +0000
Message-ID: <145696.rc748700714@nixpkgs.nixlore.dev>
In-Reply-To: <145696.patch.8956b48fa130@nixpkgs.nixlore.dev>
References: <145696@nixpkgs.nixlore.dev> <145696.patch.8956b48fa130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145696#discussion_r748700714
X-GitHub-Login: ruuda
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

Why was this comment removed? I would keep it, then if that issue ever gets resolved we can switch back to the Pypi version.
