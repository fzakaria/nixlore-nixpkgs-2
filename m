From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: 8.40 -> 8.5.0
Date: Tue, 23 Mar 2021 15:06:37 +0000
Message-ID: <117318.rc599657387@nixpkgs.nixlore.dev>
In-Reply-To: <117318.rc599422182@nixpkgs.nixlore.dev>
References: <117318@nixpkgs.nixlore.dev> <117318.rc599422182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117318#discussion_r599657387
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -36,9 +38,20 @@ buildPythonPackage rec {
>      wheel
>    ];
>  
> +  checkInputs = [
> +    pytest

Sure, but I highly doubt it, at least if the tests try to use the GPU.
