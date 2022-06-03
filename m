From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ocrmypdf: 13.4.6 -> 13.4.7
Date: Fri, 03 Jun 2022 18:50:33 +0000
Message-ID: <176138.rc889245521@nixpkgs.nixlore.dev>
In-Reply-To: <176138.patch.1922caf3f499@nixpkgs.nixlore.dev>
References: <176138@nixpkgs.nixlore.dev> <176138.patch.1922caf3f499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176138#discussion_r889245521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage rec {
>      postFetch = ''
>        rm "$out/.git_archival.txt"
>      '';
> -    hash = "sha256-Hd9vsw+UEpE7juYSCiHhXtxaC58OtS/Uy20Jdp6QXPA=";
> +    hash = "sha256-jCfMCjh8MdH5K76iyJCgtkgPtpxnCxlXlzttTIzINPk=";
>    };
>  
>    SETUPTOOLS_SCM_PRETEND_VERSION = version;

patches need to be updated.
