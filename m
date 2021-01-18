From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Mon, 18 Jan 2021 14:43:45 +0000
Message-ID: <98767.rc559614106@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.a07fd55968ef@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.a07fd55968ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r559614106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-pep8/default.nix b/pkgs/development/python-modules/setuptools-pep8/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "This package exposes the pep8 style guide checker as a sub-command of setup.py";
> +    homepage = "https://pypi.python.org/pypi/setuptools-pep8";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ doronbehar ];
> +  };
> +
> +}

```suggestion
  };
}
```
