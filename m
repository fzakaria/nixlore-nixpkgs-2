From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 17:20:37 +0000
Message-ID: <253711.rc1327987630@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1327987630
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_bzip2/default.nix b/pkgs/development/python-modules/indexed_bzip2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchPypi
> +, isPy3k
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "indexed_bzip2";
> +  version = "1.5.0";
> +

```suggestion
  format = "setuptools";

```
