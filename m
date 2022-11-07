From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Mon, 07 Nov 2022 20:08:51 +0000
Message-ID: <200033.rc1015851799@nixpkgs.nixlore.dev>
In-Reply-To: <200033.patch.9a82a9b52489@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev> <200033.patch.9a82a9b52489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#discussion_r1015851799
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -235,11 +235,11 @@ let
>      fetchAttrs = {
>        sha256 =
>          if cudaSupport then
> -          "sha256-Z9GDWGv+1YFyJjudyshZfeRJsKShoA1kIbNR3h3GxPQ="
> +          "sha256-FO3mvxr+c3kWOhIRRdJ0gBOHrPr2LKrtjZvYaPp8Xu0="
>          else if stdenv.isDarwin then
> -          "sha256-i3wiJHD4+pgTvDMhnYiQo9pdxxKItgYnc4/4wGt2NXM="
> +          "sha256-/C6HUTHvRd+3LL4repJWWQq+2UXgO5za4xXZhhNxNrM="

```suggestion
          "sha256-xF36ctkzH/LGvKhrcrqVDz5tUqFnYsFaOzjf3aJUTtU="
```
from ofborg
