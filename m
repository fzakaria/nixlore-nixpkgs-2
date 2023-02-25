From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 19:46:45 +0000
Message-ID: <161084.rc1117968367@nixpkgs.nixlore.dev>
In-Reply-To: <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117968367
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -142,6 +147,20 @@ lib.mkOption {
> [...]
> +# is like
> +lib.mkOption {
> +  type = lib.types.package;
> +  default = pkgs.python39Packages.pytorch;
> +  defaultText = lib.literalExpression "pkgs.python39Packages.pytorch";
> +  description = "The pytorch package to use. This is an example and doesn't actually do anything.";
> +}
> +```

````suggestion
```
:::
````
the example block needs to be closed or bad things will happen in the output
