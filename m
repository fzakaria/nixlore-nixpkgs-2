From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Wed, 07 Jun 2023 14:19:22 +0000
Message-ID: <218239.rc1221684837@nixpkgs.nixlore.dev>
In-Reply-To: <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1221684837
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +gcc8Stdenv.mkDerivation rec {
> +  pname = "xcrysden";
> +  version = "1.6.2";
> +
> +  src = fetchurl {
> +    url = "http://www.xcrysden.org/download/xcrysden-${version}.tar.gz";
> +    sha256 = "sha256-gRc27lmL7BpbQn/RDk4GOjDdfK2ulqQ6ULNs6QpPUD8=";

```suggestion
    hash = "sha256-gRc27lmL7BpbQn/RDk4GOjDdfK2ulqQ6ULNs6QpPUD8=";
```
