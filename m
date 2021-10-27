From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: 2021-08-11 -> 2021-10-27
Date: Wed, 27 Oct 2021 21:00:53 +0000
Message-ID: <143216.rc737843534@nixpkgs.nixlore.dev>
In-Reply-To: <143216.patch.6fb462ccb48c@nixpkgs.nixlore.dev>
References: <143216@nixpkgs.nixlore.dev> <143216.patch.6fb462ccb48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143216#discussion_r737843534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
> @@ -18,7 +18,7 @@ let
>    perlDeps = buildEnv {
>      name = "hydra-perl-deps";
>      paths = with perlPackages; lib.closePropagation
> -      [ ModulePluggable
> +      [
>          CatalystActionREST
>          CatalystAuthenticationStoreDBIxClass

```suggestion
      CatalystActionREST
      CatalystAuthenticationStoreDBIxClass
```
