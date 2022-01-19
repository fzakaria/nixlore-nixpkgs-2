From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Wed, 19 Jan 2022 15:35:21 +0000
Message-ID: <140889.rc787874124@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.56b3968becfb@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.56b3968becfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r787874124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/lcalc/default.nix b/pkgs/development/libraries/science/math/lcalc/default.nix
> @@ -1,94 +1,37 @@
>  { lib, stdenv
> +, autoreconfHook
> +, gengetopt
> +, pkg-config
>  , fetchurl
>  , fetchpatch

```suggestion
```
