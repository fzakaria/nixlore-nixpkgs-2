From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trvial-builders.nix: nixpkgs-fmt
Date: Wed, 30 Jun 2021 21:28:14 +0000
Message-ID: <128730.rc661823155@nixpkgs.nixlore.dev>
In-Reply-To: <128730.patch.34eea8e8def1@nixpkgs.nixlore.dev>
References: <128730@nixpkgs.nixlore.dev> <128730.patch.34eea8e8def1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128730#discussion_r661823155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -572,49 +576,52 @@ rec {
> [...]
>    testVersion =
> -    { package,
> -      command ? "${package.meta.mainProgram or package.pname or package.name} --version",
> -      version ? package.version,
> +    { package
> +    , command ? "${package.meta.mainProgram or package.pname or package.name} --version"
> +    , version ? package.version
> +    ,

```suggestion
```
that is extra and shouldn't cause any rebuilds.
