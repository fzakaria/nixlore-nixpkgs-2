From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:54:45 +0000
Message-ID: <191532.rc973611963@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.20c95ad03a73@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.20c95ad03a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973611963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-js-reverse/default.nix b/pkgs/development/python-modules/django-js-reverse/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rev = "7cab78c4531780ab4b32033d5104ccd5be1a246a";
> +    sha256 = "sha256-oA4R5MciDMcSsb+GAgWB5jhj+nl7E8t69u0qlx2G93E=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-requires_system_checks-list-or-tuple";
> +      url = "https://patch-diff.githubusercontent.com/raw/ierror/django-js-reverse/pull/113.patch";

```suggestion
      url = "https://github.com/ierror/django-js-reverse/commit/1477ba44b62c419d12ebec86e56973f1ae56f712.patch";
```
