From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Tue, 23 Mar 2021 03:00:39 +0000
Message-ID: <116570.rc599230057@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc598025733@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc598025733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r599230057
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "plum_py";
> +  version = "0.4.0";
> +  format = "wheel";
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version format;

Yup, packaged from source now, with tests.
