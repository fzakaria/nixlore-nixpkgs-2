From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sqlalchemy: 1.3.23 -> 1.4.13
Date: Sat, 08 May 2021 00:03:39 +0000
Message-ID: <121854.rc628624965@nixpkgs.nixlore.dev>
In-Reply-To: <121854.patch.a8603d184c72@nixpkgs.nixlore.dev>
References: <121854@nixpkgs.nixlore.dev> <121854.patch.a8603d184c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121854#discussion_r628624965
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
> @@ -1,11 +1,31 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0swhwfdgpnmkd83ncf8jvs6jd561k88d0kingm6yzh1hysvrrs8n";
> +  };
> +
> +  propagatedBuildInputs = [
> +    dateutil
> +    simplejson

`simplejson` seems only a [requirement for the tests](https://github.com/marshmallow-code/marshmallow/blob/dev/setup.py#L5).
