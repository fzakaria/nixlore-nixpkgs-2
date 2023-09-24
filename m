From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs manual: doc python: add hyperlinks to Python section
Date: Sun, 24 Sep 2023 16:54:40 +0000
Message-ID: <252156.rc1335216820@nixpkgs.nixlore.dev>
In-Reply-To: <252156.patch.5ffdccfe2b01@nixpkgs.nixlore.dev>
References: <252156@nixpkgs.nixlore.dev> <252156.patch.5ffdccfe2b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252156#discussion_r1335216820
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -32,17 +32,17 @@ Each interpreter has the following attributes:
>  
>  - `libPrefix`. Name of the folder in `${python}/lib/` for corresponding interpreter.
>  - `interpreter`. Alias for `${python}/bin/${executable}`.
> -- `buildEnv`. Function to build python interpreter environments with extra packages bundled together. See section *python.buildEnv function* for usage and documentation.
> -- `withPackages`. Simpler interface to `buildEnv`. See section *python.withPackages function* for usage and documentation.
> +- `buildEnv`. Function to build python interpreter environments with extra packages bundled together. See section [*python.buildEnv function*](#python.buildenv-function) for usage and documentation.
> +- `withPackages`. Simpler interface to `buildEnv`. See section [*python.withPackages function*](#python.withpackages-function) for usage and documentation.

```suggestion
- `withPackages`. Simpler interface to `buildEnv`. See [](#python.withpackages-function) for usage and documentation.
```
