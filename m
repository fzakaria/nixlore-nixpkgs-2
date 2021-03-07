From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:21:38 +0000
Message-ID: <115339.rc589053327@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589053327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/naproche/default.nix b/pkgs/applications/science/logic/naproche/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # test suite requires 'stack exec'
> +  doCheck = false;
> +  libraryToolDepends = [ hpack ];
> +  executableHaskellDepends = [
> +    base bytestring containers ghc-prim mtl network process split text
> +    threads time transformers utf8-string uuid yaml
> +  ];
> +  prePatch = "hpack";

```suggestion
  ];

  prePatch = "hpack";
```
