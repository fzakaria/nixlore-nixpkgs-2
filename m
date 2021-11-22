From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:15:59 +0000
Message-ID: <146990.rc754266944@nixpkgs.nixlore.dev>
In-Reply-To: <146990.patch.f8cef8ca9128@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev> <146990.patch.f8cef8ca9128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#discussion_r754266944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pycodestyle/default.nix b/pkgs/development/python-modules/pytest-pycodestyle/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [
> +    pycodestyle
> +    pytest
> +  ];
> +
> +  meta = {
> +    description = "pytest plugin to run pycodestyle";
> +    homepage = "https://pypi.org/project/pytest-pycodestyle/";

```suggestion
    homepage = "https://github.com/henry0312/pytest-pycodestyle";
```
