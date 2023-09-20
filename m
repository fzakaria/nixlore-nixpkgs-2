From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binsort: init at 0.4-1
Date: Wed, 20 Sep 2023 09:13:22 +0000
Message-ID: <256254.rc1331322070@nixpkgs.nixlore.dev>
In-Reply-To: <256254.r1635151062@nixpkgs.nixlore.dev>
References: <256254@nixpkgs.nixlore.dev> <256254.r1635151062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256254#discussion_r1331322070
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/binsort/default.nix b/pkgs/tools/misc/binsort/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "binsort";
> +  version = "0.4-1";
> +  src = fetchurl {
> +    url = "http://neoscientists.org/~tmueller/binsort/download/binsort-${version}.tar.gz";
> +    sha256 = "l9T0LlDslxCgZYf8NrbsRly7bREOTGwptLteeg3TNRg=";
> +  };
> +  installPhase = ''

```suggestion

  installPhase = ''
```
