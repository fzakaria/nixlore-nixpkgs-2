From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hydra-unstable: refactor
Date: Tue, 01 Mar 2022 19:45:52 +0000
Message-ID: <157072.rc817088313@nixpkgs.nixlore.dev>
In-Reply-To: <157072.patch.7dafad63a4cd@nixpkgs.nixlore.dev>
References: <157072@nixpkgs.nixlore.dev> <157072.patch.7dafad63a4cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157072#discussion_r817088313
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
> @@ -1,18 +1,153 @@
> [...]
> +        boehmgc
> +      ];
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "hydra";
> +  version = "unstable-2021-08-11";
> +
> +  src = fetchFromGitHub {

`undefined variable 'fetchFromGitHub' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/development/tools/misc/hydra/default.nix:85:9`

(Needs to be added at the top.)
