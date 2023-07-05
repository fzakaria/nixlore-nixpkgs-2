From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 5.0.3 -> 6.0.4
Date: Wed, 05 Jul 2023 14:40:49 +0000
Message-ID: <237929.rc1253216230@nixpkgs.nixlore.dev>
In-Reply-To: <237929.r1514696507@nixpkgs.nixlore.dev>
References: <237929@nixpkgs.nixlore.dev> <237929.r1514696507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237929#discussion_r1253216230
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/tools/synadm.nix b/pkgs/servers/matrix-synapse/tools/synadm.nix
> @@ -6,12 +6,12 @@
> [...]
> -  version = "0.41.2";
> +  version = "0.41.3";
>    format = "setuptools";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-wSpgc1umBMLCc2ThfYSuNNnzqWXyEQM0XhTuOAQaiXg=";
> +    hash = "sha256-gWEgLpSE77XdocAZqN1i/vR5dvYFsgsg5zs5Dj90V/o=";

This commit is presumably an accidental inclusion? Could you rebase to remove it?
