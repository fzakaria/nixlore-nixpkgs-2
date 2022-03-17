From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Thu, 17 Mar 2022 11:05:12 +0000
Message-ID: <164328.rc829001055@nixpkgs.nixlore.dev>
In-Reply-To: <164328.r912974394@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.r912974394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r829001055
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-eqnos/default.nix b/pkgs/development/python-modules/pandoc-eqnos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pandoc-xnos ];
> +
> +  meta = with lib; {
> +    description = "Pandoc-eqnos is a pandoc filter for numbering equations and their references when converting from markdown to other formats.";
> +    homepage = "https://github.com/tomduck/pandoc-eqnos";
> +    license = licenses.gpl3;

See https://github.com/tomduck/pandoc-eqnos/blob/master/setup.py#L6-L8

```suggestion
    license = licenses.gpl3Only;
```
