From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Tue, 23 Aug 2022 21:51:50 +0000
Message-ID: <188032.rc953139227@nixpkgs.nixlore.dev>
In-Reply-To: <188032.patch.986c31401e06@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev> <188032.patch.986c31401e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#discussion_r953139227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -734,6 +734,51 @@ work in any of the formats supported by `buildPythonPackage` currently,
> [...]
> +using the popular Sphinx documentation generator.
> +It is setup to automatically find common documentation source paths and
> +render them using the default `html` style.
> +
> +```
> +  outputs = [
> +    "doc"
> +  ];

```suggestion
```nix
  outputs = [
    "out"
    "doc"
  ];
```

we should add the out output so that people do not forget it and things break.
