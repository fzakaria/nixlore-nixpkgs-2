From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Wed, 22 Feb 2023 09:56:35 +0000
Message-ID: <217476.rc1114091188@nixpkgs.nixlore.dev>
In-Reply-To: <217476.patch.02d3d66754a2@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev> <217476.patch.02d3d66754a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#discussion_r1114091188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -12,22 +12,23 @@
>  , extra-cmake-modules

```
nix-env failed:
error: undefined variable 'stdenv'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/tools/misc/turbo/default.nix:41:33:

           40|
           41|     buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
             |                                 ^
           42|
```
