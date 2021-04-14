From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic: 1.8 -> 1.8.1
Date: Wed, 14 Apr 2021 22:26:41 +0000
Message-ID: <119477.rc613626310@nixpkgs.nixlore.dev>
In-Reply-To: <119477.patch.4f6a4bc607b3@nixpkgs.nixlore.dev>
References: <119477@nixpkgs.nixlore.dev> <119477.patch.4f6a4bc607b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119477#discussion_r613626310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pydantic";
> -  version = "1.8";
> +  version = "1.8.1";
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {

Missing hash update.
