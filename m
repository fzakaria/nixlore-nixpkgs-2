From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Thu, 10 Sep 2020 11:57:43 +0000
Message-ID: <97465.rc486278554@nixpkgs.nixlore.dev>
In-Reply-To: <97465.patch.547b38233643@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.patch.547b38233643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r486278554
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -10,9 +22,9 @@ stdenv.mkDerivation rec {
>      sha256 = "153inyvvnl17hq1w3nsa783havznaykdam2yrj775bmi2wg6fvwn";
>    };
>  
> -  nativeBuildInputs = [ asciidoc asciidoctor makeWrapper ];
> +  nativeBuildInputs = [ buildPackages.asciidoc buildPackages.asciidoctor makeWrapper ];

What is `buildPackages`? I'm not too familiar with the x-comp infra.
