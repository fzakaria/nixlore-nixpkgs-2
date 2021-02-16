From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.base64: 3.4.0 -> 3.5.0
Date: Tue, 16 Feb 2021 13:41:30 +0000
Message-ID: <112955.rc576830469@nixpkgs.nixlore.dev>
In-Reply-To: <112955.patch.db8a6de2be36@nixpkgs.nixlore.dev>
References: <112955@nixpkgs.nixlore.dev> <112955.patch.db8a6de2be36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112955#discussion_r576830469
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/base64/default.nix b/pkgs/development/ocaml-modules/base64/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/mirage/ocaml-base64/releases/download/v${version}/base64-v${version}.tbz";
> -    sha256 = "0d0n5gd4nkdsz14jnxq13f1f7rzxmndg5xql039a8wfppmazd70w";
> +    sha256 = "sha256-WJ3pwAV46/54QZismBjTWGxHSyMWts0+HEbMsfYq46Q=";
>    };
>  
>    buildInputs = [ bos dune-configurator ];

`dune-configurator` is no longer needed.

```suggestion
  buildInputs = [ bos ];
```
