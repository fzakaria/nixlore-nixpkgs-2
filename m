From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: 2021-08-11 -> 2021-10-27
Date: Fri, 26 Nov 2021 06:42:12 +0000
Message-ID: <143216.rc757260551@nixpkgs.nixlore.dev>
In-Reply-To: <143216.rc737843534@nixpkgs.nixlore.dev>
References: <143216@nixpkgs.nixlore.dev> <143216.rc737843534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143216#discussion_r757260551
X-GitHub-Login: Mindavi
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

It's moved up now
