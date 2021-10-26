From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqeal: master, add dependency
Date: Tue, 26 Oct 2021 09:31:18 +0000
Message-ID: <142858.rc736338336@nixpkgs.nixlore.dev>
In-Reply-To: <142858.patch.488137e4926f@nixpkgs.nixlore.dev>
References: <142858@nixpkgs.nixlore.dev> <142858.patch.488137e4926f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142858#discussion_r736338336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
> @@ -1,4 +1,5 @@
>  { coq, mkCoqDerivation, mathcomp, bignums, paramcoq, multinomials,
> +  mathcomp-real-closed,
>    lib, which, version ? null }:

```suggestion
{ coq, mkCoqDerivation, mathcomp, bignums, paramcoq, multinomials, mathcomp-real-closed
, lib, which, version ? null }:
```
