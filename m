From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 2 -> 8, overhaul tests
Date: Fri, 13 Aug 2021 23:50:04 +0000
Message-ID: <133556.rc688829702@nixpkgs.nixlore.dev>
In-Reply-To: <133556.patch.dca4f328194d@nixpkgs.nixlore.dev>
References: <133556@nixpkgs.nixlore.dev> <133556.patch.dca4f328194d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133556#discussion_r688829702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene-hardened-malloc/default.nix b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
> @@ -1,15 +1,24 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/GrapheneOS/hardened_malloc/archive/${version}.tar.gz";
> -    sha256 = "0zsl4vl65ic6lw5rzcjzvcxg8makg683abnwvy60zfap8hvijvjb";
> +    sha256 = "0lipyd2pb1bmghkyv9zmg25jwcglj7m281f01zlh3ghz3xlfh0ym";
>    };
>  
> +
> +  doCheck = true;

```suggestion
  };

  doCheck = true;
```
