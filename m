From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-ordered-model: init at 3.7.4
Date: Thu, 27 Jul 2023 06:23:53 +0000
Message-ID: <245371.rc1275785360@nixpkgs.nixlore.dev>
In-Reply-To: <245371.patch.39b79c104f9e@nixpkgs.nixlore.dev>
References: <245371@nixpkgs.nixlore.dev> <245371.patch.39b79c104f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245371#discussion_r1275785360
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ordered-model/default.nix b/pkgs/development/python-modules/django-ordered-model/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "django-ordered-model";
> +  version = "3.7.4";
> +  format = "pyproject";
> +
> +  disabled = isPy27;
> +

```suggestion
```
Python2 is no longer maintained, so it is not needed here.
