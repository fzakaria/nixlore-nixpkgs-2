From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Mon, 09 Aug 2021 21:19:59 +0000
Message-ID: <132164.rc685529014@nixpkgs.nixlore.dev>
In-Reply-To: <132164.patch.4a82d49f91b5@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev> <132164.patch.4a82d49f91b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164#discussion_r685529014
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/immutabledict/default.nix b/pkgs/development/python-modules/immutabledict/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ylnddj3x1zvak4fp69bk2c56k3zbfgrf2q5jk9kvlj61zrvhgv7";
> +  };
> +
> +  # No tests in PyPI archive
> +  doCheck = false;

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck
