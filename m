From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Mon, 09 Aug 2021 20:38:38 +0000
Message-ID: <133075.rc685504499@nixpkgs.nixlore.dev>
In-Reply-To: <133075.patch.15858a251a3a@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.patch.15858a251a3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r685504499
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildPythonPackage rec {
>    pname = "fsspec";
> -  version = "2021.06.0";
> +  version = "2021.07.0";

atleast python3Packages.s3fs has to be updated since the current version depends on 06 and master depends on 07
check the other packages that depend on this
