From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Wed, 14 Jun 2023 12:12:25 +0000
Message-ID: <237640.rc1229507609@nixpkgs.nixlore.dev>
In-Reply-To: <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev> <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640#discussion_r1229507609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rapyd-modernauth/default.nix b/pkgs/development/python-modules/django-rapyd-modernauth/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    setuptools,
> +    sqlparse,
> +    zipp
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "django-rapyd-modernauth";
> +    version = "0.0.4";

```suggestion
  pname = "django-rapyd-modernauth";
  version = "0.0.4";
```
we use 2 spaces for nix files
