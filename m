From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.conda: disable on python 3.10+
Date: Wed, 17 May 2023 19:09:20 +0000
Message-ID: <232466.rc1196952657@nixpkgs.nixlore.dev>
In-Reply-To: <232466.patch.1d2e6b872cfa@nixpkgs.nixlore.dev>
References: <232466@nixpkgs.nixlore.dev> <232466.patch.1d2e6b872cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232466#discussion_r1196952657
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
> @@ -15,6 +16,8 @@ buildPythonPackage rec {
>    pname = "conda";
>    version = "4.3.16";
>  
> +  disabled = pythonAtLeast "3.10";

Can you link to upstream on why?
