From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Sat, 30 Oct 2021 16:10:23 +0000
Message-ID: <116690.rc739669643@nixpkgs.nixlore.dev>
In-Reply-To: <116690.rc670553394@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.rc670553394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r739669643
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/autosubst/default.nix b/pkgs/development/coq-modules/autosubst/default.nix
> @@ -1,15 +1,18 @@
> [...]
> +{ lib, mkCoqDerivation, coq, mathcomp-ssreflect,
> +  version ? null, origin ? null }:
>  with lib;
>  
>  mkCoqDerivation {
> -  pname = "autosubst";
> +  pname   = "autosubst";
> +  owner   = "uds-psl";

```suggestion
```
