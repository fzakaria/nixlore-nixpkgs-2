From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.doc: build offline documentation
Date: Thu, 25 May 2023 06:52:17 +0000
Message-ID: <230533.rc1205070988@nixpkgs.nixlore.dev>
In-Reply-To: <230533.patch.d7341fd6a614@nixpkgs.nixlore.dev>
References: <230533@nixpkgs.nixlore.dev> <230533.patch.d7341fd6a614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230533#discussion_r1205070988
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python_docs_theme/default.nix b/pkgs/development/python-modules/python_docs_theme/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ sphinx ];
> +
> +  pythonImportsCheck = [ "python_docs_theme" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/python/python_docs_theme";

Typo?

```suggestion
    homepage = "https://github.com/python/python-docs-theme";
```
