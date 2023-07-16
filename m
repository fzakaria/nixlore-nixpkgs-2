From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Sun, 16 Jul 2023 22:06:40 +0000
Message-ID: <231940.rc1264754123@nixpkgs.nixlore.dev>
In-Reply-To: <231940.rc1264721011@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.rc1264721011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1264754123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -191,6 +191,13 @@ list-id: configuration-variable-list
>  source: ../config-options.json
>  ```
>  
> +## Calling Nixpkgs from the Module System {#sec-invoke-nixpkgs-by-module}
> +
> +For [module system](#module-system) application authors, Nixpkgs provides a reusable module for the purpose of invoking Nixpkgs. Most users should not have to be aware of this. The documentation for its options is meant to be re-exposed in the application's documentation and is therefore not repeated here.

"Module system application authors" is precisely as intended.
I'd characterize the audience in roughly descending guesstimated size

- module system users
- module authors
- module system application authors
- module system contributors (although larger if you consider `types.nix` beyond `submodule`, which we technically should)
