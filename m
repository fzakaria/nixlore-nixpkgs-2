From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 18 Feb 2021 18:44:22 +0000
Message-ID: <113244.rc578662587@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r593509684@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r593509684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r578662587
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/paste.nix b/pkgs/applications/version-management/sourcehut/paste.nix
> @@ -20,10 +20,9 @@ buildPythonPackage rec {
>  
>    preBuild = ''
>      export PKGVER=${version}
> +    export SRHT_PATH=${srht}/${python.sitePackages}/srht

Add python dependency
