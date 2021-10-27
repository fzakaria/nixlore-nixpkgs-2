From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttercup-desktop: init at 2.13.0
Date: Wed, 27 Oct 2021 18:58:09 +0000
Message-ID: <142814.rc737759986@nixpkgs.nixlore.dev>
In-Reply-To: <142814.patch.6021b2895ec3@nixpkgs.nixlore.dev>
References: <142814@nixpkgs.nixlore.dev> <142814.patch.6021b2895ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142814#discussion_r737759986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/buttercup-desktop/default.nix b/pkgs/tools/security/buttercup-desktop/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "buttercup-desktop";
> +  version = "2.12.0";
> +  name = "buttercup-desktop-${version}";

```suggestion
  name = "${pname}-${version}";
```
