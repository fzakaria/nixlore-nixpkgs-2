From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 18 Feb 2021 18:44:06 +0000
Message-ID: <113244.rc578662409@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r593509684@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r593509684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r578662409
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/meta.nix b/pkgs/applications/version-management/sourcehut/meta.nix
> @@ -36,19 +39,20 @@ in buildPythonPackage rec {
> [...]
>      weasyprint
> +    prometheus_client
> +    dnspython
>    ];
>  
>    preBuild = ''
>      export PKGVER=${version}
> +    export SRHT_PATH=${srht}/${python.sitePackages}/srht

Add python dependency
