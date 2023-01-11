From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wheel: 0.37.1 -> 0.38.4
Date: Wed, 11 Jan 2023 08:58:03 +0000
Message-ID: <210131.rc1066728954@nixpkgs.nixlore.dev>
In-Reply-To: <210131.patch.cc69ffa15cc7@nixpkgs.nixlore.dev>
References: <210131@nixpkgs.nixlore.dev> <210131.patch.cc69ffa15cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210131#discussion_r1066728954
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
> @@ -7,14 +7,14 @@
> [...]
>    format = "other";
>  
>    src = fetchFromGitHub {
>      owner = "pypa";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-JlTmUPY3yo/uROyd3nW1dJa23zbLhgQTwcmqZkPOrHs=";
> +    sha256 = "sha256-t6jV2iGBLYF7FCkt/SWcYqR2wzOHxAcFC6RhnKgv/Pk=";

```suggestion
    hash = "sha256-t6jV2iGBLYF7FCkt/SWcYqR2wzOHxAcFC6RhnKgv/Pk=";
```
