From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Thu, 28 Apr 2022 05:13:40 +0000
Message-ID: <170664.rc860487713@nixpkgs.nixlore.dev>
In-Reply-To: <170664.patch.0835e45f22d5@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev> <170664.patch.0835e45f22d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#discussion_r860487713
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/graphql/cohttp.nix b/pkgs/development/ocaml-modules/graphql/cohttp.nix
> @@ -10,7 +10,7 @@ buildDunePackage rec {
>  
>    useDune2 = true;
>  
> -  nativeBuildInputs = [ ocaml-crunch ];
> +  nativeBuildInputs = [ crunch ];

```suggestion
  nativeBuildInputs = [ crunch.bin ];
```

Not tested.
