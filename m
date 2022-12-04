From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.configargparse: test YAMLConfigFileParser
Date: Sun, 04 Dec 2022 16:19:11 +0000
Message-ID: <204405.rc1038995817@nixpkgs.nixlore.dev>
In-Reply-To: <204405.patch.8b8b63492d60@nixpkgs.nixlore.dev>
References: <204405@nixpkgs.nixlore.dev> <204405.patch.8b8b63492d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204405#discussion_r1038995817
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configargparse/default.nix b/pkgs/development/python-modules/configargparse/default.nix
> @@ -25,12 +25,15 @@ buildPythonPackage rec {
> [...]
> +  pythonImportsCheck = [
> +    "configargparse"
> +  ];
>  
>    meta = with lib; {
>      description = "A drop-in replacement for argparse";
>      homepage = "https://github.com/bw2/ConfigArgParse";
> +    changelog = "https://github.com/bw2/ConfigArgParse/releases/tag/v${version}";

@fabaff In which sense is that a changelog? Upstream doesn't publish release notes with their tags.
