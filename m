From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python*Packages.azure-core: 1.23.1 -> 1.24.0, fix tests
Date: Sun, 15 May 2022 18:07:11 +0000
Message-ID: <173179.rc873204393@nixpkgs.nixlore.dev>
In-Reply-To: <173179.rc873204322@nixpkgs.nixlore.dev>
References: <173179@nixpkgs.nixlore.dev> <173179.rc873204322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173179#discussion_r873204393
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-core/default.nix b/pkgs/development/python-modules/azure-core/default.nix
> @@ -15,16 +15,26 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "1.23.1";
> +  version = "1.24.0";
>    pname = "azure-core";
>    disabled = isPy27;

Maybe in a separate PR?
