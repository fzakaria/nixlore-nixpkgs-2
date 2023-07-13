From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kingstvis: init at 3.6.1
Date: Thu, 13 Jul 2023 20:04:38 +0000
Message-ID: <243315.rc1263005038@nixpkgs.nixlore.dev>
In-Reply-To: <243315.patch.183e7ca1b7dc@nixpkgs.nixlore.dev>
References: <243315@nixpkgs.nixlore.dev> <243315.patch.183e7ca1b7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243315#discussion_r1263005038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kingstvis/default.nix b/pkgs/applications/science/electronics/kingstvis/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +let
> +
> +  pkg = stdenv.mkDerivation (rec {
> +    pname = "kingstvis";
> +    version = "3.6.1";
> +
> +    src = fetchurl {
> +      url = "http://res.kingst.site/kfs/KingstVIS_v3.6.1.tar.gz";

```suggestion
      url = "http://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
```
