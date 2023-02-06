From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] advi: init at 2.0.0
Date: Mon, 06 Feb 2023 22:20:36 +0000
Message-ID: <214814.rc1097979920@nixpkgs.nixlore.dev>
In-Reply-To: <214814.patch.20e25046ff0b@nixpkgs.nixlore.dev>
References: <214814@nixpkgs.nixlore.dev> <214814.patch.20e25046ff0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214814#discussion_r1097979920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = with lib;
> +    {
> +      homepage = "http://advi.inria.fr/";
> +      description = "Active-DVI is a Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX.";
> +      license = licenses.lgpl21Only;
> +      maintainers = [ maintainers.xworld21 ];
> +    };

```suggestion
  meta = with lib; {
    homepage = "http://advi.inria.fr/";
    description = "Active-DVI is a Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX.";
    license = licenses.lgpl21Only;
    maintainers = [ maintainers.xworld21 ];
  };
```
