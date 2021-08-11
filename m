From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 10:20:34 +0000
Message-ID: <133482.rc686697765@nixpkgs.nixlore.dev>
In-Reply-To: <133482.patch.94a5b4ecf73c@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev> <133482.patch.94a5b4ecf73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#discussion_r686697765
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -2150,6 +2150,21 @@ let
> [...]
>    };
>  
> +  CatalystPluginPrometheusTiny = buildPerlPackage {
> +    pname = "Catalyst-Plugin-PrometheusTiny";
> +    version = "0.005";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/S/SY/SYSPETE/Catalyst-Plugin-PrometheusTiny-0.005.tar.gz";
> +      sha256 = "a42ef09efdc3053899ae007c41220d3ed7207582cc86e491b4f534539c992c5a";

```suggestion
      url = "mirror://cpan/authors/id/S/SY/SYSPETE/Catalyst-Plugin-PrometheusTiny-0.006.tar.gz";
      sha256 = "1hd2nv21c2mq3yvhsys4a276bdwr5igs4b73m99v7ymzpabvjf9b";
```
