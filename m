From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.configargparse: test YAMLConfigFileParser
Date: Sun, 04 Dec 2022 21:56:43 +0000
Message-ID: <204405.rc1039036397@nixpkgs.nixlore.dev>
In-Reply-To: <204405.rc1038995817@nixpkgs.nixlore.dev>
References: <204405@nixpkgs.nixlore.dev> <204405.rc1038995817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204405#discussion_r1039036397
X-GitHub-Login: fabaff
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

They [do](https://github.com/bw2/ConfigArgParse/releases)...unfortunately they have a different standard than others for documenting changes.
