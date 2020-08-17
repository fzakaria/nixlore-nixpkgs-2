From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: add pytestCheckHook section
Date: Mon, 17 Aug 2020 20:15:00 +0000
Message-ID: <95700.rc471750391@nixpkgs.nixlore.dev>
In-Reply-To: <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
References: <95700@nixpkgs.nixlore.dev> <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95700#discussion_r471750391
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -538,6 +538,95 @@ buildPythonPackage rec {
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # can fail when building with other packages
> +    "socket"
> +  ];
> +```
> +Trying to concatenate the related strings to disable tests in a regular checkPhase
> +would be much harder to read. As well as this enables us to comment as to why
> +specific tests are disabled.

```suggestion
would be much harder to read. This also enables us to comment on why specific 
tests are disabled.
```
