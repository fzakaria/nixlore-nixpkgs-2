From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: init at 1.3.1
Date: Wed, 28 Jul 2021 11:43:45 +0000
Message-ID: <131736.rc678222971@nixpkgs.nixlore.dev>
In-Reply-To: <131736.patch.c925232e679c@nixpkgs.nixlore.dev>
References: <131736@nixpkgs.nixlore.dev> <131736.patch.c925232e679c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131736#discussion_r678222971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lemon-graph/default.nix b/pkgs/development/libraries/lemon-graph/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lemon-graph";
> +  version = "1.3.1";
> +
> +  src = fetchurl {
> +    url = "http://lemon.cs.elte.hu/pub/sources/lemon-${version}.tar.gz";

```suggestion
    url = "https://lemon.cs.elte.hu/pub/sources/lemon-${version}.tar.gz";
```
