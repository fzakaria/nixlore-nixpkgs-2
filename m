From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:16:22 +0000
Message-ID: <146990.rc754267307@nixpkgs.nixlore.dev>
In-Reply-To: <146990.r812519159@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev> <146990.r812519159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#discussion_r754267307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictdiffer/default.nix b/pkgs/development/python-modules/dictdiffer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    tox
> +  ];
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  meta = {
> +    description = "Dictdiffer is a helper module that helps you to diff and patch dictionaries";
> +    homepage = "https://pypi.org/project/dictdiffer/";

```suggestion
    homepage = "https://github.com/inveniosoftware/dictdiffer";
```
