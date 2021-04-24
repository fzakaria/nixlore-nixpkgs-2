From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 24 Apr 2021 10:17:35 +0000
Message-ID: <120479.rc619640053@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r644019612@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r644019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619640053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  # doc/languages-frameworks/python.section.md: [..] Attribute names in
> +  # `python-packages.nix` as well as `pname`s should match the library's name
> +  # on PyPI, but be normalized according to [PEP
> +  # 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This
> +  # means that characters should be converted to lowercase [..]
> +  src = fetchPypi {
> +    pname = "ManimPango";
> +    version = "0.2.6";

```suggestion
    inherit version;
```
