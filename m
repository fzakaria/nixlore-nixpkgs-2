From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-webpush: init at 0.3.4
Date: Mon, 09 Oct 2023 03:08:40 +0000
Message-ID: <258404.rc1349833061@nixpkgs.nixlore.dev>
In-Reply-To: <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
References: <258404@nixpkgs.nixlore.dev> <258404.patch.69e7400b0116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258404#discussion_r1349833061
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-webpush/default.nix b/pkgs/development/python-modules/django-webpush/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, pywebpush
> +, setuptools-scm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-webpush";
> +  version = "0.3.4";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
We have a new parameter for the format.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
