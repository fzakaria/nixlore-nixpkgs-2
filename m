From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:48:23 +0000
Message-ID: <136489.rc706597276@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.bea75890b777@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.bea75890b777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706597276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
> @@ -0,0 +1,73 @@
> [...]
> +    inherit nim;
> +    nim_builder = callPackage ../development/nim-packages/nim_builder { };
> +    buildNimPackage =
> +      callPackage ../development/nim-packages/build-nim-package { };
> +    fetchNimble = callPackage ../development/nim-packages/fetch-nimble { };
> +
> +    astpatternmatching =
> +      callPackage ../development/nim-packages/astpatternmatching { };

```suggestion
    buildNimPackage = callPackage ../development/nim-packages/build-nim-package { };
    fetchNimble = callPackage ../development/nim-packages/fetch-nimble { };

    astpatternmatching = callPackage ../development/nim-packages/astpatternmatching { };
```
