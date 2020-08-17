From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: add pytestCheckHook section
Date: Mon, 17 Aug 2020 20:13:01 +0000
Message-ID: <95700.rc471749364@nixpkgs.nixlore.dev>
In-Reply-To: <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
References: <95700@nixpkgs.nixlore.dev> <95700.patch.233dc9c7d189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95700#discussion_r471749364
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -538,6 +538,95 @@ buildPythonPackage rec {
> [...]
> +`--ignore` will tell pytest to ignore that file or directory from being
> +collected as part of a test run. This is useful is a file uses a package
> +which is not available in nixpkgs, thus skipping that test file is much
> +easier than having to create a new package.
> +
> +`-k` is used to define a predicate for test names. In this example, we are
> +filtering out tests which contain `download` or `update` in their test case name.
> +In pytest==6.0.1, the use of "\" to continue a line ' not download \` has

```suggestion
In pytest==6.0.1, the use of "\" to continue a line (e.g. `` not download \`` has
```
