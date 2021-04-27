From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glsurf: build with ocaml 4.05
Date: Tue, 27 Apr 2021 09:38:09 +0000
Message-ID: <120799.rc621042361@nixpkgs.nixlore.dev>
In-Reply-To: <120799.patch.94b4453ff407@nixpkgs.nixlore.dev>
References: <120799@nixpkgs.nixlore.dev> <120799.patch.94b4453ff407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120799#discussion_r621042361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camlimages/4.2.4.nix b/pkgs/development/ocaml-modules/camlimages/4.2.4.nix
> @@ -0,0 +1,75 @@
> [...]
> +    branch = "4.2.4";
> +    homepage = "https://gitlab.com/camlspotter/camlimages";
> +    description = "OCaml image processing library";
> +    license = licenses.lgpl2Only;
> +    maintainers = [
> +      maintainers.vbgl
> +      maintainers.sternenseemann
> +    ];

```suggestion
    maintainers = with maintainers; [ vbgl sternenseemann ];
```
